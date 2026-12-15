from pathlib import Path
import urllib.request

ROOT = Path(__file__).resolve().parent
DATA = ROOT / "data"
DATA.mkdir(exist_ok=True)
target = DATA / "WA_Fn-UseC_-HR-Employee-Attrition.csv"
url = "https://raw.githubusercontent.com/mragpavank/ibm-hr-analytics-attrition-dataset/master/WA_Fn-UseC_-HR-Employee-Attrition.csv"
if not target.exists():
    print("Downloading published IBM HR Analytics practice dataset mirror...")
    urllib.request.urlretrieve(url, target)
print(f"Dataset ready: {target} ({target.stat().st_size:,} bytes)")
print("Expected benchmark: 1,470 records, 35 columns. Verify after loading.")
