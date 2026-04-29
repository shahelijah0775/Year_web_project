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
            "content": f"""Проанализируй стиль эссе.
Выдай JSON с полями: 
scientific_quality (насколько научный стиль), 
conversational_absence (есть ли разговорные выражения), 
coherence (связность текста), 
score 0-5, 
explanation

Текст эссе:
{essay_text}"""
        }
    ],
    temperature=0.2,
    max_completion_tokens=8192,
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
            "content": f"""Проанализируй грамматику эссе.
Выдай JSON с полями:
spelling_errors (список ошибок),
punctuation_errors (список ошибок),
syntax_errors (список ошибок),
score 0-5,
summary

Текст эссе:
{essay_text}"""
        }
    ],
    temperature=0.2,
    max_completion_tokens=8192,
    stream=False
)

raw2 = response2.choices[0].message.content
clean2 = raw2.strip().removeprefix("```json").removeprefix("```").removesuffix("```").strip()
result2 = json.loads(clean2)
print(json.dumps(result2, ensure_ascii=False, indent=2))

final_result = {
    "style": result,
    "grammar": result2
}

final_result = {
    "style": result,
    "grammar": result2
}

with open('language_result.json', 'w', encoding='utf-8') as f:
    json.dump(final_result, f, ensure_ascii=False, indent=2)

print("Saved to language_result.json")