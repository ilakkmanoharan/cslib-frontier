#!/usr/bin/env python3
"""Optional isolated Lean checker; never invokes generated code on the host."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import uuid

PINNED_IMAGE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9_./:-]*@sha256:[a-f0-9]{64}$")
DECLARATION = re.compile(r"^[A-Za-z_][A-Za-z0-9_'.]*$")
BANNED = re.compile(r"\b(?:sorry|admit|sorryAx|axiom|unsafe)\b|#\s*(?:eval|run)|\b(?:run_tac|elab|macro_rules)\b")
ALLOWED = {"propext", "Quot.sound", "Classical.choice"}
LIMIT = 128*1024

def audit(text, decl):
    if "error:" in text or re.search(r"\bsorryAx\b",text): raise ValueError("checker error or sorryAx")
    pattern = re.compile(r"^'"+re.escape(decl)+r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])\s*$", re.M)
    hits=pattern.findall(text)
    if len(hits)!=1:raise ValueError("expected exactly one declaration audit")
    deps=[x.strip() for x in hits[0].split(",") if x.strip()]
    if not set(deps)<=ALLOWED:raise ValueError("unapproved axiom dependency")
    return deps

def run(image,source,decl,timeout):
    if not PINNED_IMAGE.fullmatch(image):raise ValueError("use preprovisioned digest-pinned trusted Lean image")
    if not DECLARATION.fullmatch(decl):raise ValueError("invalid declaration")
    raw=source.read_bytes()
    if len(raw)>100_000 or BANNED.search(raw.decode("utf-8")):raise ValueError("candidate exceeds limit or contains prohibited syntax")
    if not shutil.which("docker"):raise ValueError("Docker is unavailable; use an independently isolated trusted checker")
    # No key, working directory, host home, agent or credentials exposed to container.
    with tempfile.TemporaryDirectory(prefix="lp-lean-") as temp:
        d=Path(temp);d.chmod(0o755);audit_source=raw+b"\n#print axioms "+decl.encode()+b"\n"
        f=d/"Candidate.lean";f.write_bytes(audit_source);f.chmod(0o444)
        name="lp-lean-"+uuid.uuid4().hex
        base=["docker","run","--rm","--pull=never","--name",name,"--network","none","--read-only","--cap-drop","ALL","--security-opt","no-new-privileges","--pids-limit","128","--memory","1g","--cpus","1","--user","65534:65534","--tmpfs","/tmp:rw,noexec,nosuid,size=64m","--mount",f"type=bind,src={d},dst=/input,readonly","--entrypoint","lean",image]
        def invoke(args):
            with tempfile.TemporaryFile() as log:
                try:
                    p=subprocess.run(base+args,stdin=subprocess.DEVNULL,stdout=log,stderr=subprocess.STDOUT,timeout=timeout,check=False)
                except subprocess.TimeoutExpired:
                    subprocess.run(["docker","rm","-f",name],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL,timeout=10,check=False)
                    raise ValueError("isolated checker timed out")
                log.seek(0);data=log.read(LIMIT+1)
            if len(data)>LIMIT or p.returncode!=0:raise ValueError("checker failed or exceeded output limit")
            return data
        version=invoke(["--version"]);output=invoke(["/input/Candidate.lean"])
        deps=audit(output.decode("utf-8",errors="replace"),decl)
        return {"status":"isolated_kernel_candidate_pass","source_sha256":hashlib.sha256(raw).hexdigest(),"audited_source_sha256":hashlib.sha256(audit_source).hexdigest(),"toolchain":version.decode().strip(),"image":image,"declaration":decl,"axioms":deps,"log_sha256":hashlib.sha256(output).hexdigest(),"note":"Not delivery-ready: trusted observer must validate statement equivalence, exact registered target/checker, dependencies and provenance; no automatic promotion."},output

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--image",required=True);p.add_argument("--source",type=Path,required=True);p.add_argument("--declaration",required=True);p.add_argument("--log",type=Path,required=True);p.add_argument("--timeout",type=int,default=60);a=p.parse_args()
    if not 1<=a.timeout<=180:p.error("timeout must be 1..180 seconds")
    try:
        r,log=run(a.image,a.source,a.declaration,a.timeout)
        # Private log and explicitly named path only. Do not publish raw logs.
        with a.log.open("xb") as f:f.write(log)
        a.log.chmod(0o600);print(json.dumps(r,indent=2))
    except (OSError,ValueError,subprocess.SubprocessError) as e:raise SystemExit("BLOCKER: "+str(e))
if __name__=="__main__":main()
