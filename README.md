# 📝 Login, To-Do List & Library Management System

A web-based application developed using **Python, Flask, MySQL, HTML, CSS, and JavaScript** as part of the Introduction to Database Systems course at Alexandria National University.

The project combines a user authentication system, a personal To-Do list, and a Library Management System. It demonstrates relational database design, SQL queries, table relationships, CRUD operations, search functionality, file uploads, and Flask-MySQL integration.

**Name:** Mohamed Mahmoud  
**ID:** 2304096  
**Contribution:** Database design, Flask backend, user authentication, To-Do list functionality, library management, SQL implementation, and image upload functionality.

---

## ✨ Features

### 🔐 User Authentication
- User registration using name, email, and password.
- User login and logout.
- Password hashing using bcrypt.
- Session management.
- Protected pages that require authentication.

### ✅ To-Do List
- Add new tasks.
- Edit existing tasks.
- Mark tasks as completed or pending.
- Delete tasks.
- Each user can manage only their own tasks.

### 📚 Library Management System

The library section manages six main entities:

- **Authors:** Add, view, edit, and delete authors.
- **Publishers:** Add and manage publishers.
- **Categories:** Add and manage book categories.
- **Books:** Add, view, edit, and delete books.
- **Members:** Add and manage library members.
- **Loans:** Record book loans and manage book returns.

Additional book information includes its title, price, publication year, author, publisher, category, and cover image.

### 🔎 Library Search and Queries

- **F2.1 – Search Books (WHERE):** Search using a title keyword, minimum price, maximum price, and selected categories.
- Results are displayed from the cheapest book to the most expensive.
- Uses parameterized SQL queries (prepared statements) to handle user input safely.
- **F2.2 – Catalogue (JOIN):** Display books with their related author, publisher, and category information using SQL JOIN operations.

### 🖼️ Image Uploads
- Upload book cover images.
- Upload author photos.
- Display uploaded images in the library interface.
- Support JPG, JPEG, PNG, and WEBP extensions.
- Generate unique filenames for uploaded images.

### 🎨 User Interface
- Responsive interface.
- Light and dark mode for the To-Do application.
- Styled forms, tables, and navigation.
- Input validation and error messages.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Python | Main programming language |
| Flask | Web framework and backend routing |
| MySQL | Relational database management |
| PyMySQL | Connect Python to MySQL |
| bcrypt | Password hashing |
| HTML5 | Web page structure |
| CSS3 | Styling and responsive layout |
| JavaScript | Client-side validation and interface interactions |
| Jinja2 | Dynamic HTML templates |
| Werkzeug | Secure filename handling for uploads |

---

## 🗄️ Database Design

The application uses MySQL databases for user authentication, To-Do tasks, and library management.

### 1. Users

Stores registered user information.

| Column | Description |
|---|---|
| `user_id` | Primary key |
| `email` | Unique user email |
| `name` | User's name |
| `password_hash` | Bcrypt password hash |
| `registration_date` | Account creation date |

### 2. To-Dos

Stores tasks belonging to registered users.

| Column | Description |
|---|---|
| `todo_id` | Primary key |
| `user_id` | Foreign key referencing `users.user_id` |
| `title` | Task title |
| `is_done` | Task completion status |
| `created_at` | Task creation date |

**Relationship:** One user can have multiple tasks. Each task belongs to one user.

### 3. Author

Stores information about library authors.

| Column | Description |
|---|---|
| `author_id` | Primary key |
| `name` | Author's name |
| `country` | Author's country |
| `photo` | Uploaded author photo path |

### 4. Publisher

Stores publisher information.

| Column | Description |
|---|---|
| `publisher_id` | Primary key |
| `name` | Publisher's name |
| `country` | Publisher's country |

### 5. Category

Stores book categories.

| Column | Description |
|---|---|
| `category_id` | Primary key |
| `name` | Category name |

### 6. Book

Stores information about library books.

| Column | Description |
|---|---|
| `book_id` | Primary key |
| `title` | Book title |
| `price` | Book price |
| `publish_year` | Publication year |
| `author_id` | Foreign key referencing `AUTHOR.author_id` |
| `publisher_id` | Foreign key referencing `PUBLISHER.publisher_id` |
| `category_id` | Foreign key referencing `CATEGORY.category_id` |
| `cover_image` | Uploaded book cover path |

### 7. Member

Stores library member information.

### 8. Loan

Stores book borrowing and return records.

**Library relationships:**
- One author can have multiple books.
- One publisher can publish multiple books.
- One category can contain multiple books.
- Members can have loan records.
- Each loan is associated with a book and a member.

The foreign keys maintain relationships and referential integrity between the library tables.

---

## 📸 Screenshots

Add screenshots of the current application to the `screenshots/` directory and update the filenames if necessary.

### 1. User Registration

![Registration Page](screenshots/register.png)

Users can create an account by entering their information.

### 2. Login Page

![Login Page](screenshots/login.png)

Registered users can log in to access the application.

### 3. My To-Do List

![To-Do List](screenshots/todo-list.png)

Users can manage their personal tasks.

### 4. Add New Task

![Add Task Page](screenshots/add-task.png)

Users can add tasks to their To-Do list.

### 5. Library Dashboard

![Library Dashboard](screenshots/library.png)

Displays library information and available management features.

### 6. Add Book

![Add Book Page](screenshots/add-book.png)

Users can add books and upload book covers.

### 7. Add Author

![Add Author Page](screenshots/add-author.png)

Users can add authors and upload author photos.

---

## ⚙️ Installation and Setup

### Prerequisites

Make sure you have installed:

- Python 3
- MySQL Server
- Git (optional)

### Step 1: Clone the Repository

```bash
git clone https://github.com/rewansrour123/My_Todo_list.git
cd My_Todo_list
```

Alternatively, download the repository and open its folder in VS Code.

### Step 2: Create a Virtual Environment

```bash
python -m venv venv
```

Activate it on Windows PowerShell:

```powershell
.\venv\Scripts\Activate.ps1
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Configure Environment Variables

Create a `.env` file in the project root directory using `.env.example` as a template.

Example configuration:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=registration
DB_PORT=3306
SECRET_KEY=replace_with_a_random_secret_key

LIBRARY_DB_NAME=Librarry
```

Replace the example values with your actual MySQL configuration.

**Security note:** Never upload your real `.env` file or database credentials to GitHub.

### Step 5: Create the Databases

Open MySQL Workbench or DBeaver and execute the SQL scripts included in the project.

Make sure the required databases and tables are created:

- User and To-Do tables in the registration database.
- Author, Publisher, Category, Book, Member, and Loan tables in the library database.

Check that all primary keys and foreign keys are configured correctly.

**Important:** If an SQL script contains `DROP DATABASE` or `DROP TABLE`, back up important data before executing it.

### Step 6: Prepare Image Upload Folders

The application stores uploaded images inside the Flask static directory.

Expected structure:

```text
static/
├── style.css
└── uploads/
    ├── books/
    └── authors/
```

The application creates the upload folders automatically if the corresponding code is configured in `app.py`.

### Step 7: Run the Application

From the project root directory:

```bash
python app.py
```

Open your browser:

http://127.0.0.1:5000/

Register or log in to access the application. Navigate to the Library section to manage library records.

---

## 🔐 Security and Validation

- Passwords are hashed using bcrypt.
- Parameterized SQL queries are used to reduce SQL injection risks.
- Protected routes require an authenticated session.
- To-Do operations verify task ownership.
- User inputs are validated.
- Environment variables are used for sensitive configuration.
- Uploaded images receive generated filenames.
- Supported image extensions are checked before saving.

**Note:** Extension validation alone does not guarantee that an uploaded file contains valid image data.

---

## 📂 Project Structure

```text
My_Todo_list/
├── app.py
├── requirements.txt
├── .env.example
├── .gitignore
├── README.md
├── schema.sql
├── templates/
│   ├── register.html
│   ├── login.html
│   ├── todos.html
│   └── library.html
├── static/
│   ├── style.css
│   └── uploads/
│       ├── books/
│       └── authors/
└── screenshots/
```

The structure above shows the main project files. Additional templates and SQL files may be included depending on the current repository version.

---

## 🎯 Learning Objectives

This project demonstrates the practical application of:

- Relational database design.
- Primary keys and foreign keys.
- Unique constraints and referential integrity.
- SQL DDL and DML statements.
- SQL WHERE, LIKE, BETWEEN, and JOIN operations.
- Prepared statements and parameterized queries.
- Flask and MySQL integration.
- User authentication and session management.
- CRUD operations.
- File uploads and image handling.
- Building dynamic web applications.

---

## 👨‍💻 Author

**Mohamed Mahmoud**  
**ID:** 2304096  
Faculty of Engineering, Alexandria National University  
Introduction to Database Systems — Lab 2 and Lab 4

