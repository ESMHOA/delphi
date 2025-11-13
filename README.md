# Delphi WhatsApp Integration using Evolution API

This project provides a Delphi module to send WhatsApp messages and files using the self-hosted, open-source **Evolution API**. It includes a VCL demo application to showcase its usage.

This solution is a free alternative to paid services and gives you full control over your environment.

## Project Files

*   `EvolutionApiService.pas`: A Delphi unit containing the `TEvolutionApiService` class. This class handles the communication with your local Evolution API server.
*   `WhatsAppDemo.dfm` & `WhatsAppDemo.pas`: A VCL demo application that shows how to use the `TEvolutionApiService` class to send text messages and PDF files.
*   `docker-compose.yml`: A configuration file to easily run the Evolution API server using Docker.
*   `SETUP_INSTRUCTIONS.md`: Detailed, step-by-step instructions on how to set up the Evolution API server on your machine.

## Dependencies

*   **Delphi:** Requires the **Indy (Internet Direct)** components for `TIdHTTP` and the built-in **JSON** library. These are included by default in modern Delphi versions.
*   **Server:** Requires **Docker Desktop** to be installed on your machine to run the Evolution API server.

## Quick Start: How to Run This Project

### 1. Set Up the Server

Before you can run the Delphi application, you **must** set up and run the Evolution API server.

**Follow the detailed steps in the `SETUP_INSTRUCTIONS.md` file.**

This process involves:
1.  Installing Docker Desktop.
2.  Running a command to start the server.
3.  Connecting your WhatsApp account by scanning a QR code.

### 2. Configure and Run the Delphi Demo Application

Once your server is running, you can use the Delphi demo app to send messages.

1.  Open the `WhatsAppDemo` project in your Delphi IDE.
2.  Compile and run the project.
3.  The form will be pre-filled with the default server settings:
    *   **Base URL:** `http://localhost:8080`
    *   **API Key:** `MySecretApiKey`
    *   **Instance Name:** `my-phone`
    *   If you changed these in the `docker-compose.yml` or during setup, update them on the form.
4.  Enter a destination **Destination** phone number (including country code, e.g., `21891...` for Libya).
5.  **To Send a Text Message:**
    *   Type your message in the **Message** field.
    *   Click the "Send Text Message" button.
6.  **To Send a PDF File:**
    *   In the **File Path** field, enter the full local path to a PDF file on your computer (e.g., `C:\Users\You\Documents\test.pdf`).
    *   You can also add an optional caption in the **Message** field.
    *   Click the "Send PDF File" button.
7.  A message box will appear showing the raw JSON response from your Evolution API server.

## How to Integrate `EvolutionApiService.pas` into Your Own Project

1.  **Add the unit to your project:** Copy `EvolutionApiService.pas` to your project's source directory and add it to your project.
2.  **Add it to your `uses` clause:** In the unit where you want to send a message, add `EvolutionApiService` to your `uses` clause.
3.  **Create an instance and use it:**

    ```delphi
    uses EvolutionApiService, System.SysUtils;

    procedure TMyForm.ButtonSendClick(Sender: TObject);
    var
      EvoApi: TEvolutionApiService;
      Response: string;
      BaseUrl, ApiKey, InstanceName, DestNumber, Msg, FilePath, FileName: string;
    begin
      BaseUrl := 'http://localhost:8080';
      ApiKey := 'MySecretApiKey';
      InstanceName := 'my-phone';
      DestNumber := '21891...'; // Target number

      EvoApi := TEvolutionApiService.Create(BaseUrl, ApiKey, InstanceName);
      try
        // --- Send a text message ---
        Msg := 'This is a test from my custom Delphi app!';
        Response := EvoApi.SendTextMessage(DestNumber, Msg);
        ShowMessage(Response);

        // --- Send a PDF file ---
        FilePath := 'C:\path\to\file.pdf';
        FileName := ExtractFileName(FilePath);
        Msg := 'Here is your document.';
        Response := EvoApi.SendPdfFile(DestNumber, FileName, FilePath, Msg);
        ShowMessage(Response);

      finally
        EvoApi.Free;
      end;
    end;
    ```
