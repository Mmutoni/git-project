#!/bin/bash


# author:Maureen M
#Description: deployment of the applications for dev envirnoment
#dare: March 18th 2026


#Variables
java_url="https://github.com/utrains/JavaApplicationServiceManager-JASM/raw/refs/heads/main/bioMedical-1.0.8.jar"
jar_file="bioMedical-1.0.8.jar"

port=8087

# Update system
echo "Updating packages..."
sudo apt update -y

# Install wget if not installed
if ! command -v wget &> /dev/null
then
    echo "Installing wget..."
    sudo apt install -y wget
fi

echo "Download successful."

# Run application in background
echo "Starting application on port $PORT.."

echo" Download the jar file."
 wget -O "$jar_file" -L "$java_url"


echo "Running the JAR file..."
java -jar $jar_file > app.log 2>1&

echo "Checking application status..."
if curl -s http://localhost:$PORT > /dev/null; then
    echo "✅ Application is running at http://localhost:$PORT"
else
     echo "⚠ Application may still be starting. Check logs:"
    echo "tail -f app.log"
fi

echo "Checking application status..."

if curl -s http://localhost:$PORT > /dev/null; then
    echo "✅ Application is running at http://localhost:$PORT"
else
    echo "⚠ Application may still be starting. Check logs:"
    echo "tail -f app.log"
fi