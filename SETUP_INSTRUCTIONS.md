# How to Set Up and Run Evolution API Server

This guide will walk you through setting up the Evolution API server on your local machine using Docker. This is the recommended method as it simplifies the installation process significantly.

## Prerequisites

You need to have **Docker** and **Docker Compose** installed on your system. Docker is a platform that allows you to run applications in isolated environments called containers.

*   **For Windows:** The easiest way to get both is by installing [**Docker Desktop**](https://www.docker.com/products/docker-desktop/). It includes Docker, Docker Compose, and a graphical user interface for managing your containers.

## Step-by-Step Instructions

### Step 1: Download the Configuration File

You should already have the `docker-compose.yml` file in your project directory. This file defines how to run the Evolution API and its required database (MongoDB).

### Step 2: Open a Terminal (Command Prompt or PowerShell)

Navigate to the directory where you saved the `docker-compose.yml` file. You can do this using the `cd` command.

For example, if you saved the file in `C:\Projects\DelphiWhatsApp`, you would type:
```
cd C:\Projects\DelphiWhatsApp
```

### Step 3: Start the Server

Run the following command in your terminal:

```
docker-compose up -d
```

*   `docker-compose up`: This command tells Docker Compose to start the services defined in your `docker-compose.yml` file.
*   `-d`: This flag runs the containers in "detached mode," meaning they will run in the background, and you can continue to use your terminal.

Docker will now download the necessary images (the Evolution API and MongoDB) and start them. This might take a few minutes the first time.

### Step 4: Verify that the Server is Running

After the command finishes, you can check if the containers are running with:

```
docker ps
```

You should see two containers listed: `evolution_api` and `evolution_mongodb`.

The API server should now be running and accessible at `http://localhost:8080`.

### Step 5: Connect Your WhatsApp Account

Now you need to create an "instance" and connect it to your WhatsApp account by scanning a QR code.

1.  **Open your web browser** and navigate to `http://localhost:8080`. You should see the Evolution API's Swagger documentation page. This page lists all the available API commands.

2.  **Find the `instance/create` endpoint.** This is used to create a new session for your WhatsApp account.

3.  **Execute the create instance command:**
    *   Click on the `POST /instance/create` endpoint to expand it.
    *   Click the "Try it out" button.
    *   You can leave the request body as it is, or give your instance a name, for example:
        ```json
        {
          "instanceName": "my-phone",
          "token": "my-instance-token",
          "qrcode": true
        }
        ```
    *   Click the "Execute" button.

4.  **Get the QR Code:**
    *   In the response from the previous step, you will get a base64 encoded QR code string.
    *   Copy this entire string.
    *   Use an online "base64 to image" converter (you can search for one on Google) to turn this string into a viewable QR code image.

5.  **Scan the QR Code:**
    *   Open WhatsApp on your phone.
    *   Go to **Settings > Linked Devices > Link a Device**.
    *   Scan the QR code you just generated.

### Step 6: Ready to Go!

Your WhatsApp account is now connected to the Evolution API server running on your machine. The server is ready to receive commands from your Delphi application to send messages and files.

**Your API Key:** The key to access your server is defined in the `docker-compose.yml` file. By default, it is `MySecretApiKey`. You will need this key in the Delphi application.

**To stop the server** at any time, navigate to the same directory in your terminal and run:
```
docker-compose down
```
