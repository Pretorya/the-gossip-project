🗣️ The Gossip Project

A Ruby on Rails web application inspired by social networks (Facebook-style) where users can create, like, and comment on gossips.
The project implements user authentication, authorization, and social interactions without using Devise or other authentication gems (except bcrypt).

📌 Features
👤 User Management

User registration (sign up)

Secure password handling using bcrypt

Login and logout system (sessions)

Automatic login after signup

🔐 Authentication & Authorization

Only logged-in users can:

Create gossips

View gossip details

Comment on gossips

Like or unlike gossips

Only the author of a gossip can:

Edit it

Delete it

📝 Gossips

Create, read, update, and delete gossips (CRUD)

Each gossip is associated with the logged-in user

Gossips are displayed:

On the home page

On city pages

On a dedicated gossip show page

💬 Comments

Users can comment on gossips

Each comment belongs to a user and a gossip

Comments cannot be created without authentication

❤️ Likes

Users can like and unlike gossips

A gossip can have many likes

A user can like a gossip only once

Like counter is displayed on:

Gossip index page

City page

Gossip show page

🧭 Navigation Bar

Dynamic navbar:

If user is not logged in → “Sign up / Log in”

If user is logged in → “Log out”

🛠 Tech Stack

Ruby on Rails

PostgreSQL (or SQLite in development)

HTML / ERB

CSS / Bootstrap (optional)

bcrypt (for password encryption)

🗂 Database Schema
Models and Relationships

User

has_many :gossips

has_many :comments

has_many :likes

Gossip

belongs_to :user

has_many :comments

has_many :likes

Comment

belongs_to :user

belongs_to :gossip

Like

belongs_to :user

belongs_to :gossip

uniqueness validation on [user_id, gossip_id]

🔐 Authentication Logic

Passwords are stored securely using has_secure_password

User session is managed with session[:user_id]

A current_user helper method is defined in ApplicationController

Access control implemented with before_action :authenticate_user

🚀 Installation & Setup
1. Clone the repository
git clone https://github.com/your-username/the-gossip-project.git
cd the-gossip-project

2. Install dependencies
bundle install

3. Setup the database
rails db:create
rails db:migrate
rails db:seed

4. Start the server
rails server


Then open your browser at:

http://localhost:3000

🧪 Usage

Create an account (Sign up)

Log in with your email and password

Create a new gossip

View gossips from other users

Comment and like gossips

Edit or delete your own gossips

Log out

🔒 Security Rules

Users must be authenticated to:

create gossips

view gossip details

comment

like

Users can only edit or delete their own gossips

Strong parameters are used to prevent mass assignment

📁 Project Structure (MVC)

Controllers:

UsersController

SessionsController

GossipsController

CommentsController

LikesController

Models:

User

Gossip

Comment

Like

Views:

users/

sessions/

gossips/

comments/

❌ Restrictions

The following gems are NOT allowed:

Devise

Clearance

OmniAuth

The only authentication gem used is:

bcrypt

📈 Future Improvements

User profile pages

Notifications system

Search bar for gossips

Pagination

Styling improvements (Bootstrap / Tailwind)

Admin dashboard

Image upload for gossips