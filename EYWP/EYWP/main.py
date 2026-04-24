import subprocess
import sys

python = sys.executable 

subprocess.run([python, "paddle_ocr_image2text.py"], check=True)
subprocess.run([python, "analyzer.py"], check=True)
subprocess.run([python, "fact_checker.py"], check=True)
subprocess.run([python, "language_analyzer.py"], check=True)