# BicoLikha

BicoLikha is a Django-based web application designed as an e-commerce platform and management hub for showcasing and selling artworks by Bicolano artists. The project integrates artist portfolios, user accounts, shopping carts, reviews, analytics, and an AI chat assistant.

Follow the instructions below to set up and run this project on a new laptop.

---

## Prerequisites

Before beginning, ensure you have the following software installed on your machine:

1. **Python 3.10+** (Ensure you check the option to "Add Python to PATH" during installation)
2. **Git**
3. **MySQL Server** (Recommended to use **XAMPP** for a local server setup with phpMyAdmin, or standalone MySQL Server / MySQL Workbench)

---

## Setup Instructions

### 1. Clone the Repository
Open your terminal (or PowerShell/Command Prompt on Windows) and clone the project repository:
```bash
git clone <github.com/Pyxious/BicoLikha.git>
cd BicoLikh
```

### 2. Configure the MySQL Database
Django is configured to connect to a MySQL database named `bl_db_adet`.

1. **Start MySQL Service**: Start MySQL through the **XAMPP Control Panel** or run your system's MySQL service.
2. **Create the Database**:
   - Open your MySQL client (e.g., phpMyAdmin at `http://localhost/phpmyadmin` or MySQL Workbench).
   - Create a new database named `bl_db_adet` using utf8mb4:
     ```sql
     CREATE DATABASE bl_db_adet CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
     ```
3. **Import Database Dump**:
   - Locate the database dump file `bl_db_ade.sql in the project root directory.
   - **Using phpMyAdmin**:
     - Select `bl_db_adet` from the sidebar.
     - Go to the **Import** tab.
     - Choose `bl_db_v1.sql` from the project folder and click **Import**.

### 3. Set Up Virtual Environment
Create and activate a virtual environment to isolate the project's dependencies:

* **On Windows (PowerShell/CMD)**:
  ```powershell
  python -m venv .venv
  .\.venv\Scripts\activate
  ```


### 4. Install Project Dependencies
With the virtual environment activated, install the required packages:
```bash
pip install --upgrade pip 
pip install -r requirements.txt
```
If that does not work, try:
```bash 
python -m pip install --upgrade
python -m pip install -r requirements.txt
```

### 5. Configure Environment Variables
Create a file named `.env` in the root of the project (same directory as `manage.py`) to store the Gemini API key for the AI Chat feature:
```env
GEMINI_API_KEY=your_gemini_api_key_here
```

### 6. Run Database Migrations
Verify the database schema matches the model state by running Django migrations:
```bash
python manage.py migrate
```

### 7. Run the Development Server
Start the local Django server:
```bash
python manage.py runserver
```

Once started, the application will be accessible at: **`http://127.0.0.1:8000/`**

---

## Application Access & Credentials

### Portal URLs
- **Customer Facing Catalog**: `http://127.0.0.1:8000/`
- **Hidden Administrative Dashboard**: `http://127.0.0.1:8000/bk-staff-entry-7721/login/`
- **Django Default Admin Site**: `http://127.0.0.1:8000/admin/`

### Creating a New Administrative Account
If you need a new administrator account, run the following command in your terminal and follow the prompts or you can use the existing administrative accounts:

username: admin
password: AdminPassword@123

```bash
python manage.py createsuperuser
```
