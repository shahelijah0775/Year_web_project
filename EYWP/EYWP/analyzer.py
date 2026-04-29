import os
import json
from groq import Groq

with open('recognized_text.txt', 'r', encoding='utf-8') as f:
    essay_text = f.read()

client = Groq(api_key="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")

print(essay_text[:200]) 

response = client.chat.completions.create(
    model="llama-3.3-70b-versatile",
    messages=[
        {
            "role": "system",
            "content": "Ты эксперт по оценке исторических эссе. Отвечай строго в JSON, без пояснений вне JSON. Язык ответа: русский."
        },
        {
            "role": "user",
            "content": f"""Проанализируй эссе по критериям и выдай JSON:

topic_compliance: соответствие теме, score 0-5, explanation
problem: сформулирована ли проблема, found true/false, analytical_quality низкая/средняя/высокая, explanation
thesis: есть ли тезис, found true/false, quality низкая/средняя/высокая, explanation
composition: структура и связность, score 0-5, explanation
conclusion: есть ли итог и связан ли с тезисом, found true/false, related_to_thesis true/false, explanation

Текст эссе:
{essay_text}"""
        }
    ],
    temperature=0.2,
    max_completion_tokens=1024,
    stream=False
)


raw = response.choices[0].message.content
clean = raw.strip().removeprefix("```json").removeprefix("```").removesuffix("```").strip()
result = json.loads(clean)
print(json.dumps(result, ensure_ascii=False, indent=2))

response2 = client.chat.completions.create(
    model="llama-3.3-70b-versatile",
    messages=[
        {
            "role": "system",
            "content": "Ты эксперт по оценке исторических эссе. Отвечай строго в JSON, без пояснений вне JSON. Язык ответа: русский."
        },
        {
            "role": "user",
            "content": f"""Проанализируй аргументацию в эссе и выдай JSON:

score: общая оценка 0-20
arguments: список объектов с полями argument (текст аргумента), has_cause_effect (true/false), supports_thesis (true/false), quality низкая/средняя/высокая
explanation: общий вывод об аргументации

Текст эссе:
{essay_text}"""
        }
    ],
    temperature=0.2,
    max_completion_tokens=1024,
    stream=False
)

raw2 = response2.choices[0].message.content
clean2 = raw2.strip().removeprefix("```json").removeprefix("```").removesuffix("```").strip()
result2 = json.loads(clean2)
print(json.dumps(result2, ensure_ascii=False, indent=2))
final_result = {
    "structural_analysis": result,
    "argumentation": result2
}

with open('analysis_result.json', 'w', encoding='utf-8') as f:
    json.dump(final_result, f, ensure_ascii=False, indent=2)