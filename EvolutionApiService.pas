unit EvolutionApiService;

interface

uses
  System.SysUtils, System.Classes, IdHTTP, System.JSON;

type
  TEvolutionApiService = class
  private
    FBaseUrl: string;
    FApiKey: string;
    FInstanceName: string;
    FIdHTTP: TIdHTTP;
  public
    constructor Create(const ABaseUrl, AApiKey, AInstanceName: string);
    destructor Destroy; override;
    function SendTextMessage(const ADestination, AMessage: string): string;
    function SendPdfFile(const ADestination, AFileName, AFilePath, AMessage: string): string;
  end;

implementation

{ TEvolutionApiService }

constructor TEvolutionApiService.Create(const ABaseUrl, AApiKey, AInstanceName: string);
begin
  FBaseUrl := ABaseUrl;
  FApiKey := AApiKey;
  FInstanceName := AInstanceName;
  FIdHTTP := TIdHTTP.Create;
end;

destructor TEvolutionApiService.Destroy;
begin
  FIdHTTP.Free;
  inherited;
end;

function TEvolutionApiService.SendTextMessage(const ADestination, AMessage: string): string;
var
  Url: string;
  RequestBody: TStringStream;
  JsonBody: TJSONObject;
begin
  Url := Format('%s/message/sendText/%s', [FBaseUrl, FInstanceName]);
  JsonBody := TJSONObject.Create;
  try
    JsonBody.AddPair('number', TJSONString.Create(ADestination));
    JsonBody.AddPair('textMessage', TJSONObject.Create.AddPair('text', TJSONString.Create(AMessage)));

    RequestBody := TStringStream.Create(JsonBody.ToString, TEncoding.UTF8);
    try
      FIdHTTP.Request.ContentType := 'application/json';
      FIdHTTP.Request.CustomHeaders.Clear;
      FIdHTTP.Request.CustomHeaders.AddValue('apikey', FApiKey);
      Result := FIdHTTP.Post(Url, RequestBody);
    finally
      RequestBody.Free;
    end;
  finally
    JsonBody.Free;
  end;
end;

function TEvolutionApiService.SendPdfFile(const ADestination, AFileName, AFilePath, AMessage: string): string;
var
  Url: string;
  FormData: TIdMultiPartFormDataStream;
  JsonBody: TJSONObject;
begin
  Url := Format('%s/message/sendFile/%s', [FBaseUrl, FInstanceName]);
  FormData := TIdMultiPartFormDataStream.Create;
  JsonBody := TJSONObject.Create;
  try
    JsonBody.AddPair('text', TJSONString.Create(AMessage));

    FormData.AddFormField('number', ADestination);
    FormData.AddFormField('options', JsonBody.ToString);
    FormData.AddFile('file', AFilePath, 'application/pdf');

    FIdHTTP.Request.ContentType := FormData.RequestContentType;
    FIdHTTP.Request.CustomHeaders.Clear;
    FIdHTTP.Request.CustomHeaders.AddValue('apikey', FApiKey);

    Result := FIdHTTP.Post(Url, FormData);
  finally
    JsonBody.Free;
    FormData.Free;
  end;
end;

end.
