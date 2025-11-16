unit MainFormU;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  WPP4Delphi.Client, WPP4Delphi.Model.Utils, Generics.Collections;

type
  TMainForm = class(TForm)
    imgQRCode: TImage;
    edtDestination: TEdit;
    edtMessage: TEdit;
    btnSendText: TButton;
    btnStart: TButton;
    mmLog: TMemo;
    WPPClient: TWPP4DelphiClient;
    edtFilePath: TEdit;
    btnSendFile: TButton;
    procedure btnStartClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure WPPClientStatusSession(Sender: TObject; const aStatus: string;
      const aSession: string);
    procedure WPPClientGetQRCodeInBase64(Sender: TObject;
      const aQRCodeInBase64: TBytes);
    procedure FormDestroy(Sender: TObject);
    procedure btnSendTextClick(Sender: TObject);
    procedure btnSendFileClick(Sender: TObject);
  private
    FBinariesPath: string;
    procedure Log(const aMessage: string);
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

uses
  System.IOUtils;

procedure TMainForm.Log(const aMessage: string);
begin
  mmLog.Lines.Add(FormatDateTime('hh:nn:ss', Now) + ': ' + aMessage);
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  // IMPORTANT: Set this path to where you extracted the CEF Binaries
  FBinariesPath := 'C:\Delphi\Components\CEF-Binaries';
  Log('Application started. Please provide the path to CEF binaries.');
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  if WPPClient.IsStarted then
    WPPClient.Stop;
end;

procedure TMainForm.btnStartClick(Sender: TObject);
begin
  if not TDirectory.Exists(FBinariesPath) then
  begin
    Log('Error: CEF Binaries path not found. Please set FBinariesPath correctly.');
    Exit;
  end;

  Log('Starting WPPConnect...');
  WPPClient.CEF.PathBin := FBinariesPath;
  WPPClient.Start;
end;

procedure TMainForm.WPPClientStatusSession(Sender: TObject;
  const aStatus, aSession: string);
begin
  Log('Session status: ' + aStatus);
end;

procedure TMainForm.WPPClientGetQRCodeInBase64(Sender: TObject;
  const aQRCodeInBase64: TBytes);
var
  LStream: TMemoryStream;
  Base64String: string;
begin
  Log('QR Code received. Displaying...');
  Base64String := TEncoding.UTF8.GetString(aQRCodeInBase64);

  LStream := TMemoryStream.Create;
  try
    if TNetEncoding.Base64.Decode(Base64String, LStream) then
    begin
      LStream.Position := 0;
      imgQRCode.Picture.LoadFromStream(LStream);
    end
    else
    begin
      Log('Failed to decode Base64 QR Code.');
    end;
  finally
    LStream.Free;
  end;
end;

procedure TMainForm.btnSendTextClick(Sender: TObject);
begin
  if not WPPClient.IsConnected then
  begin
    Log('Error: Not connected. Please scan the QR code first.');
    Exit;
  end;

  Log('Sending text message to ' + edtDestination.Text);
  WPPClient.SendText(edtDestination.Text, edtMessage.Text,
    procedure(const aAck: IAck)
    begin
      Log('Message sent successfully. ID: ' + aAck.id);
    end,
    procedure(const aError: IError)
    begin
      Log('Error sending message: ' + aError.error);
    end
  );
end;

procedure TMainForm.btnSendFileClick(Sender: TObject);
var
  LFileName: string;
begin
  if not WPPClient.IsConnected then
  begin
    Log('Error: Not connected. Please scan the QR code first.');
    Exit;
  end;

  if not TFile.Exists(edtFilePath.Text) then
  begin
    Log('Error: File not found at path: ' + edtFilePath.Text);
    Exit;
  end;

  LFileName := TPath.GetFileName(edtFilePath.Text);

  Log('Sending file ' + LFileName + ' to ' + edtDestination.Text);
  WPPClient.SendFile(edtDestination.Text, edtFilePath.Text, LFileName, edtMessage.Text,
    procedure(const aAck: IAck)
    begin
      Log('File sent successfully. ID: ' + aAck.id);
    end,
    procedure(const aError: IError)
    begin
      Log('Error sending file: ' + aError.error);
    end
  );
end;

end.
