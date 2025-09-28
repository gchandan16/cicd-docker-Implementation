#Use Official Python runtime as a parent image
FROM python:3.8-slim-buster

#Set the working directory in the container
WORKDIR /app

#Copy requirements.txt to the working directory
COPY requirements.txt .

#Install any needed packages specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

#copy the project files to the working directory
COPY . .

#Expose port 5000 for the Flask app
EXPOSE 5000

#Run app.py when the container launches
CMD ["python", "app.py"]
