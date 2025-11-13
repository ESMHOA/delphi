unit WhatsAppDemo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, EvolutionApiService;

type
  TMainForm = class(TForm)
    edtBaseUrl: TEdit;
    edtApiKey: TEdit;
    edtInstanceName: TEdit;
    edtDestination: TEdit;
    edtMessage: TEdit;
    edtFilePath: TEdit;
    btnSendText: TButton;
    btnSendFile: TButton;
    lblBaseUrl: TLabel;
    lblApiKey: TLabel;
    lblInstanceName: TLabel;
    lblDestination: TLabel;
    lblMessage: TLabel;
    lblFilePath: TLabel;
    procedure btnSendTextClick(Sender: TObject);
    procedure btnSendFileClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

procedure TMainForm.btnSendTextClick(Sender: TObject);
var
  EvolutionApi: TEvolutionApiService;
  Response: string;
begin
  EvolutionApi := TEvolutionApiService.Create(edtBaseUrl.Text, edtApiKey.Text, edtInstanceName.Text);
  try
    Response := EvolutionApi.SendTextMessage(edtDestination.Text, edtMessage.Text);
    ShowMessage('Response: ' + Response);
  finally
    EvolutionApi.Free;
  end;
end;

procedure TMainForm.btnSendFileClick(Sender: TObject);
var
  EvolutionApi: TEvolutionApiService;
  Response: string;
  FileName: string;
begin
  EvolutionApi := TEvolutionApiService.Create(edtBaseUrl.Text, edtApiKey.Text, edtInstanceName.Text);
  try
    FileName := ExtractFileName(edtFilePath.Text);
    Response := EvolutionApi.SendPdfFile(edtDestination.Text, FileName, edtFilePath.Text, edtMessage.Text);
    ShowMessage('Response: ' + Response);
  finally
    EvolutionApi.Free;
  end;
end;

end.
