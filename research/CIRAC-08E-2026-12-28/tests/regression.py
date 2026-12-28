import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"experiments"))
from lane_check import verify
import json
print(json.dumps(verify(),indent=2))
