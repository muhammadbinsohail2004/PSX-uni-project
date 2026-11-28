from fastapi import FastAPI
app = FastAPI()

@app.get("/") # Call the get method belonging to app, and give it the string "/".
def home():
    return {"Hello": "World"}
#Because FastAPI uses / to identify which URL this function should respond to.