# WhatsApp Integration for Delphi using Afilnet API

This project provides a simple Delphi module to send WhatsApp messages and files using the Afilnet API. It also includes a VCL demo application to showcase its usage.

## Files

*   `WhatsAppService.pas`: A Delphi unit containing the `TWhatsAppService` class. This class handles the communication with the Afilnet API to send text messages and PDF files.
*   `WhatsAppDemo.dfm`: The form file for the VCL demo application, defining the user interface.
*   `WhatsAppDemo.pas`: The code-behind for the demo application, showing how to instantiate and use the `TWhatsAppService` class.

## Dependencies

This project requires the **Indy (Internet Direct)** components, which are included by default in most Delphi installations. Specifically, it uses `IdHTTP` for making HTTP requests.

## How to Integrate `WhatsAppService.pas` into Your Project

1.  **Add the unit to your project:** Copy `WhatsAppService.pas` to your project's source directory and add it to your project in the Delphi IDE.
2.  **Add `WhatsAppService` to your `uses` clause:** In the unit where you want to send a WhatsApp message, add `WhatsAppService` to the `uses` clause of either the `interface` or `implementation` section.
3.  **Create an instance of `TWhatsAppService`:**
    ```delphi
    var
      WhatsApp: TWhatsAppService;
    begin
      // Replace with your actual Afilnet credentials
      WhatsApp := TWhatsAppService.Create('YourUser', 'YourPassword', 'YourPlatformId');
      try
        // Use the service to send messages or files
      finally
        WhatsApp.Free;
      end;
    end;
    ```
4.  **Send a text message:**
    ```delphi
    var
      Response: string;
    begin
      Response := WhatsApp.SendTextMessage('34600000000', 'Hello from your Delphi app!');
      // Process the response from the API
      ShowMessage(Response);
    end;
    ```
5.  **Send a PDF file:**
    ```delphi
    var
      Response: string;
      PdfUrl: string;
    begin
      PdfUrl := 'https://example.com/path/to/your/document.pdf';
      Response := WhatsApp.SendPdfFile('34600000000', PdfUrl, 'Here is the PDF you requested.');
      // Process the response from the API
      ShowMessage(Response);
    end;
    ```

## How to Run the Demo Application

1.  Open the `WhatsAppDemo.dpr` project file (if available) or create a new VCL project and add `WhatsAppDemo.pas`, `WhatsAppDemo.dfm`, and `WhatsAppService.pas` to it.
2.  Compile and run the project.
3.  On the main form, replace the placeholder text in the "User," "Password," and "Platform ID" fields with your actual Afilnet credentials.
4.  Enter the destination phone number (in international format, e.g., `34600000000`).
5.  Modify the message and file URL as needed.
6.  Click "Send Text Message" to send a simple text message.
7.  Click "Send PDF File" to send the PDF file from the specified URL.
8.  A message box will appear showing the raw response from the Afilnet API.

**Important:** Make sure the URL for the PDF file is publicly accessible on the internet, as Afilnet's servers will need to download it from there to send it via WhatsApp.
