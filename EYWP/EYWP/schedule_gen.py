import sys
sys.stdout.reconfigure(encoding='utf-8')
import json
import os
os.environ['PYTHONIOENCODING'] = 'utf-8'    
from urllib import response
from groq import Groq
from datetime import date

client  = Groq (api_key = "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")
def generate_schedule (reposrt_json: str) -> str:

    today = date.today().strftime("%Y-%m-%d")
    report = json.loads (reposrt_json)
    topic_score         = report["analysis"]["structural_analysis"]["topic_compliance"]["score"]
    composition_score   = report["analysis"]["structural_analysis"]["composition"]["score"]
    argumentation_score = report["analysis"]["argumentation"]["score"]
    fact_score          = report["fact_checking"]["fact_checking"]["score"]
    term_score          = report["fact_checking"]["term_checking"]["score"]
    style_score         = report["language"]["style"]["score"]
    grammar_score       = report["language"]["grammar"]["score"]
    prompt = f"""Студент сдал эссе по истории. Вот его результаты:
- Соответствие теме: {topic_score}/5
- Композиция: {composition_score}/5
- Аргументация: {argumentation_score}/20
- Факт-чекинг: {fact_score}/10
- Термины: {term_score}/5
- Стиль: {style_score}/5
- Грамматика: {grammar_score}/5

Составь персональный план подготовки на 2 недели начиная с {date.today()}.
Сосредоточься на слабых местах (низких баллах).
Каждая задача — конкретное упражнение, не общая рекомендация.
Ответь ТОЛЬКО в JSON, без лишнего текста:
[
  {{"date": "YYYY-MM-DD", "task": "..."}},
  ...
]"""
    response = client.chat.completions.create(
        model="llama-3.3-70b-versatile",
        messages=[{"role": "user", "content": prompt}]
    )

    raw = response.choices[0].message.content
    raw = raw.strip().removeprefix("```json").removesuffix("```").strip()
    return json.loads(raw)

if __name__ == "__main__":
    report_json = sys.stdin.read()
    tasks = generate_schedule(report_json)
    print(json.dumps(tasks, ensure_ascii=False))