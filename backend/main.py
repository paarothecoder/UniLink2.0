from fastapi import FastAPI, HTTPException, Header
from pydantic import BaseModel, EmailStr
from fastapi.middleware.cors import CORSMiddleware
import json
import os

app = FastAPI()


app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


DUMMY_TOKEN = "secrettoken"


USERDATA_FILE = "userdata.json"


class UserSignup(BaseModel):
    username: str
    email: EmailStr
    password: str
    confirm_password: str

class UserLogin(BaseModel):
    email: EmailStr
    password: str


def load_users():
    if not os.path.exists(USERDATA_FILE):
        return []
    with open(USERDATA_FILE, "r") as f:
        return json.load(f)


def save_users(users):
    with open(USERDATA_FILE, "w") as f:
        json.dump(users, f, indent=4)

@app.post("/signup")
def signup(user: UserSignup):
    if user.password != user.confirm_password:
        raise HTTPException(status_code=400, detail="Passwords do not match")

    users = load_users()

    if any(u["email"] == user.email for u in users):
        raise HTTPException(status_code=400, detail="Email already registered")

    new_user = {
        "username": user.username,
        "email": user.email,
        "password": user.password
    }

    users.append(new_user)
    save_users(users)

    return {"message": "User signed up successfully"}

@app.post("/login")
def login(user: UserLogin):
    users = load_users()

    for u in users:
        if u.get("email") == user.email and u.get("password") == user.password:
            return {
                "token": DUMMY_TOKEN,
                "username": u["username"],
                "email": u["email"]
            }

    raise HTTPException(status_code=401, detail="Invalid credentials")

@app.get("/profile")
def get_profile(authorization: str = Header(None)):
    if authorization != f"Bearer {DUMMY_TOKEN}":
        raise HTTPException(status_code=401, detail="Invalid or missing token")

    users = load_users()
    if not users:
        raise HTTPException(status_code=404, detail="No users found")

    user = users[0] 
    return {
        "username": user["username"],
        "email": user["email"],
        "bio": "This is your profile."
    }

@app.get("/posts")
def get_posts(authorization: str = Header(None)):
    if authorization != f"Bearer {DUMMY_TOKEN}":
        raise HTTPException(status_code=401, detail="Invalid or missing token")

    return [
        {"username": "@predency", "content": "Roots & Rhytm"},
        {"username": "@pratyush", "content": "Paaro is mine"},
        {"username": "@harsh", "content": "Doing Poll"},
    ]
