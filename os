import os

FILE = "library.txt"

def init_file():
    if not os.path.exists(FILE):
        with open(FILE, "x") as f:
            pass
        print("Library file created.")
    else:
        print("Library file already exists.")

def add_book():
    title = input("Enter book to add: ").strip()
    if not title:
        print("Book title cannot be empty.")
        return
    # Check for duplicate first
    with open(FILE, "r") as f:
        books = [line.strip() for line in f.readlines()]
    if title in books:
        print(f"'{title}' already exists in the library.")
        return
    with open(FILE, "a") as f:
        f.write(title + "\n")
    print(f"'{title}' added successfully.")

def view_books():
    try:
        with open(FILE, "r") as f:
            books = [line.strip() for line in f.readlines() if line.strip()]
        if not books:
            print("The library is empty.")
        else:
            print("\n---=Books in the Library=---")
            for i, book in enumerate(books, 1):
                print(f"  {i}. {book}")
            print(f"Total: {len(books)} book(s)\n")
    except FileNotFoundError:
        print("Library file not found. Please restart the program.")

def update_book():
    view_books()
    old = input("Enter the book title to update: ").strip()
    try:
        with open(FILE, "r") as f:
            books = [line.strip() for line in f.readlines() if line.strip()]
        if old not in books:
            print(f"'{old}' not found.")
            return
        new = input(f"Enter new title to replace '{old}': ").strip()
        if not new:
            print("New title cannot be empty.")
            return
        books = [new if b == old else b for b in books]
        with open(FILE, "w") as f:
            for book in books:
                f.write(book + "\n")
        print(f"'{old}' updated to '{new}' successfully.")
    except FileNotFoundError:
        print("Library file not found.")

def remove_book():
    view_books()
    title = input("Enter book to delete: ").strip()
    try:
        with open(FILE, "r") as f:
            books = [line.strip() for line in f.readlines() if line.strip()]
        if title not in books:
            print(f"'{title}' doesn't exist.")
            return
        books = [b for b in books if b != title]
        with open(FILE, "w") as f:
            for book in books:
                f.write(book + "\n")
        print(f"'{title}' successfully removed.")
        print("Update Complete.")
    except FileNotFoundError:
        print("Library file not found.")

def search_book():
    keyword = input("Enter book to search: ").strip().lower()
    try:
        with open(FILE, "r") as f:
            books = [line.strip() for line in f.readlines() if line.strip()]
        matches = [b for b in books if keyword in b.lower()]
        if matches:
            print(f"\n--- Search Results for '{keyword}' ---")
            for i, book in enumerate(matches, 1):
                print(f"  {i}. {book}")
            print(f"{len(matches)} result(s) found.\n")
        else:
            print(f"'{keyword}' is not in the library.")
    except FileNotFoundError:
        print("Library file not found.")

def main():
    init_file()
    while True:
        print("\nMINI LIBRARY SYSTEM")
        print("1. Add Book")
        print("2. View Books")
        print("3. Update Book")
        print("4. Remove Book")
        print("5. Search Book")
        print("6. Exit")
        try:
            choice = int(input("Enter your choice: "))
        except ValueError:
            print("Please enter a valid number.")
            continue

        if choice == 1:
            add_book()
        elif choice == 2:
            view_books()
        elif choice == 3:
            update_book()
        elif choice == 4:
            remove_book()
        elif choice == 5:
            search_book()
        elif choice == 6:
            print("Exiting the program...")
            break
        else:
            print("Invalid choice. Please try again.")

if _name_ == "_main_":
    main()