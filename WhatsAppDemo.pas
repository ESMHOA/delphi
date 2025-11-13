unit WhatsAppDemo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, WhatsAppService;

type
  TMainForm = class(TForm)
    edtUser: TEdit;
    edtPassword: TEdit;
    edtPlatformId: TEdit;
    edtDestination: TEdit;
    edtMessage: TEdit;
    edtFileUrl: TEdit;
    btnSendText: TButton;
    btnSendFile: TButton;
    lblUser: TLabel;
    lblPassword: TLabel;
    lblPlatformId: TLabel;
    lblDestination: TLabel;
    lblMessage: TLabel;
    lblFileUrl: TLabel;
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
  WhatsApp: TWhatsAppService;
  Response: string;
begin
  WhatsApp := TWhatsAppService.Create(edtUser.Text, edtPassword.Text, edtPlatformId.Text);
  try
    Response := WhatsApp.SendTextMessage(edtDestination.Text, edtMessage.Text);
    ShowMessage('Response: ' + Response);
  finally
    WhatsApp.Free;
  end;
end;

procedure TMainForm.btnSendFileClick(Sender: TObject);
var
  WhatsApp: TWhatsAppService;
  Response: string;
begin
  WhatsApp := TWhatsAppService.Create(edtUser.Text, edtPassword.Text, edtPlatformId.Text);
  try
    Response := WhatsApp.SendPdfFile(edtDestination.Text, edtFileUrl.Text, edtMessage.Text);
    ShowMessage('Response: ' + Response);
  finally
    WhatsApp.Free;
  end;
end;

end.
