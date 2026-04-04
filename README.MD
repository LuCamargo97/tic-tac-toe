# Tic Tac Toe - Sinatra Edition

[![Ruby Style Guide](https://img.shields.io/badge/code_style-rubocop-brightgreen.svg)](https://github.com/rubocop/rubocop)

A classic Tic Tac Toe web application built with **Ruby** and the **Sinatra** micro-framework. This project demonstrates Object-Oriented Programming (OOP) principles, session-based state management, and adherence to the Ruby community's style standards.

## 🌟 Key Features
* **Early Draw Detection:** The game logic identifies a "Draw" (Terminal State) as soon as no winning combinations are mathematically possible, even before the board is full.
* **Clean Code:** Fully linted with **RuboCop** following the *Ruby Style Guide*.
* **OOP Architecture:** Clear separation of concerns between `Board` (data), `Game` (logic), and `App` (web interface).
* **Autoloading:** Uses **Zeitwerk** for efficient constant management.

---

## 🚀 Tech Stack
* **Language:** Ruby 3.1.4
* **Framework:** Sinatra
* **Template Engine:** ERB (Embedded Ruby)
* **Autoloader:** Zeitwerk
* **Linter:** RuboCop
* **Styling:** CSS3 (Responsive Dark Mode)

---

## 📦 Installation & Setup

### Prerequisites
* Ruby installed (via `rbenv` or `rvm`)
* Bundler installed (`gem install bundler`)

### 📂 Project Structure

```text
.
├── app.rb
├── Gemfile
├── Gemfile.lock
├── img/
│   └── screenshot.png
├── lib/
│   ├── board.rb
│   └── game.rb
├── README.md
└── views/
    └── index.erb
```

### 👣 Steps
1. **Clone the repository:**
2. **Install dependencies using bundle install**
3. **Start the server: ruby app.rb**
4. **Play the game: Open your browser and navigate to http://localhost:4567**

![Game Screenshot](./img/screenshot.png)