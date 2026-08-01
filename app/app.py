from flask import Flask, jsonify
from datetime import datetime, timezone

app = Flask(__name__)

tasks = [
    {"id": 1, "title": "Learn Linux basics", "done": True},
    {"id": 2, "title": "Write shell scripts", "done": False},
]

@app.route("/")
def home():
    return jsonify({"message": "Task Tracker API is running"})

@app.route("/health")
def health():
    return jsonify({"status": "healthy", "time": datetime.now(timezone.utc).isoformat()})

@app.route("/tasks")
def get_tasks():
    return jsonify(tasks)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
