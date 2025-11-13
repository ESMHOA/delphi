unit WhatsAppService;

interface

uses
  System.SysUtils, IdHTTP, IdURI;

type
  TWhatsAppService = class
  private
    FUser: string;
    FPassword: string;
    FPlatformId: string;
    FIdHTTP: TIdHTTP;
    function BuildApiUrl(const AMethod, AParams: string): string;
  public
    constructor Create(const AUser, APassword, APlatformId: string);
    destructor Destroy; override;
    function SendTextMessage(const ADestination, AMessage: string): string;
    function SendPdfFile(const ADestination, AFileUrl, AMessage: string): string;
  end;

implementation

{ TWhatsAppService }

constructor TWhatsAppService.Create(const AUser, APassword, APlatformId: string);
begin
  FUser := AUser;
  FPassword := APassword;
  FPlatformId := APlatformId;
  FIdHTTP := TIdHTTP.Create;
end;

destructor TWhatsAppService.Destroy;
begin
  FIdHTTP.Free;
  inherited;
end;

function TWhatsAppService.BuildApiUrl(const AMethod, AParams: string): string;
begin
  Result := Format('https://www.afilnet.com/api/http/?class=whatsapp&method=%s&user=%s&password=%s&platformid=%s&%s',
    [AMethod, FUser, FPassword, FPlatformId, AParams]);
end;

function TWhatsAppService.SendTextMessage(const ADestination, AMessage: string): string;
var
  Url: string;
  Params: string;
begin
  try
    Params := Format('destination=%s&message=%s', [ADestination, TIdURI.URLEncode(AMessage)]);
    Url := BuildApiUrl('sendmessage', Params);
    Result := FIdHTTP.Get(Url);
  except
    on E: Exception do
      Result := 'Error: ' + E.Message;
  end;
end;

function TWhatsAppService.SendPdfFile(const ADestination, AFileUrl, AMessage: string): string;
var
  Url: string;
  Params: string;
begin
  try
    Params := Format('destination=%s&type=document&fileurl=%s&message=%s',
      [ADestination, TIdURI.URLEncode(AFileUrl), TIdURI.URLEncode(AMessage)]);
    Url := BuildApiUrl('sendfile', Params);
    Result := FIdHTTP.Get(Url);
  except
    on E: Exception do
      Result := 'Error: ' + E.Message;
  end;
end;

end.
