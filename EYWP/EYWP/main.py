import subprocess
import sys
import json

python = sys.executable

subprocess.run([python, "paddle_ocr_image2text.py"], check=True)
subprocess.run([python, "analyzer.py"], check=True)
subprocess.run([python, "fact_checker.py"], check=True)
subprocess.run([python, "language_analyzer.py"], check=True)

with open('analysis_result.json', 'r', encoding='utf-8') as f:
    analysis = json.load(f)
with open('fact_check_result.json', 'r', encoding='utf-8') as f:
    fact_check = json.load(f)
with open('language_result.json', 'r', encoding='utf-8') as f:
    language = json.load(f)

final_report = {
    "analysis": analysis,
    "fact_checking": fact_check,
    "language": language
}

with open('final_report.json', 'w', encoding='utf-8') as f:
    json.dump(final_report, f, ensure_ascii=False, indent=2)