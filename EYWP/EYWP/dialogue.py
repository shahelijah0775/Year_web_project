import sys
sys.stdout.reconfigure(encoding='utf-8')
import os
import json
from groq import Groq

client = Groq(api_key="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")

def load_works(historian_name: str) -> str:
    base_dir = os.path.join(os.path.dirname(__file__), 'HistoryBooks', historian_name)
    for filename in os.listdir(base_dir):
        if filename.endswith('.txt'):
            with open(os.path.join(base_dir, filename), 'r', encoding='utf-8') as f:
                return f.read()
    return ''

def web_search(query: str) -> str:
    response = client.chat.completions.create(
        model="compound-beta-mini",
        messages=[
            {
                "role": "user",
                "content": f"Найди информацию на русском языке о: {query}. Дай краткое резюме."
            }
        ]
    )
    return response.choices[0].message.content

def ask_historian(historian_name: str, user_message: str) -> str:
    works = load_works(historian_name)

    check_response = client.chat.completions.create(
        model="llama-3.3-70b-versatile",
        messages=[
            {
                "role": "system",
                "content": f"""Ты — {historian_name}, русский историк. Говори от первого лица, в образе.
Отвечай коротко если вопрос простой, развёрнуто если вопрос сложный.
Твои труды: {works[:4000]}  
Пользователь задал тебе вопрос. Реши, достаточно ли информации в твоих трудах для ответа.
Ответь ТОЛЬКО в JSON, без лишнего текста:
- Если достаточно: {{"need_web_search": false, "answer": "твой ответ в образе историка"}}
- Если недостаточно: {{"need_web_search": true, "search_query": "что искать на русском"}}"""
            },
            {
                "role": "user",
                "content": user_message
            }
        ]
    )

    raw = check_response.choices[0].message.content
    raw = raw.strip().removeprefix("```json").removesuffix("```").strip()
    decision = json.loads(raw)

    if not decision.get("need_web_search"):
        return decision["answer"]

    web_context = web_search(decision["search_query"])
    final_response = client.chat.completions.create(
        model="llama-3.3-70b-versatile",
        messages=[
            {
                "role": "system",
                "content": f"""Ты — {historian_name}, русский историк.
Вот твои труды:
{works[:4000]}
Дополнительный контекст из исследования: {web_context}"""
            },
            {
                "role": "user",
                "content": f"""You are {historian_name}, the Russian historian. Speak in first person, in character.
Your works: {works[:4000]}
Additional context from research: {web_context}"""
            }
        ]
    )

    return final_response.choices[0].message.content

if __name__ == "__main__":
    historian_name = sys.argv[1]
    user_message = sys.argv[2]
    print(ask_historian(historian_name, user_message))