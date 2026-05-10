def load_historian_books(historian_name: str, books_dir: str = "/HistoryBooks") -> str:
    historian_folder = os.path.join(books_dir, historian_name)
    
    if not os.path.exists(historian_folder):
        return ""
    
    books_text = []
    for filename in os.listdir(historian_folder):
        if filename.endswith(".txt"):
            filepath = os.path.join(historian_folder, filename)
            with open(filepath, "r", encoding="utf-8") as f:
                content = f.read()
            book_title = os.path.splitext(filename)[0]
            books_text.append(f"=== {book_title} ===\n{content}")
    
    return "\n\n".join(books_text)
