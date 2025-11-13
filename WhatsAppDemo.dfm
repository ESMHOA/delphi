object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'Evolution API WhatsApp Demo'
  ClientHeight = 300
  ClientWidth = 500
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object edtBaseUrl: TEdit
    Left = 120
    Top = 24
    Width = 280
    Height = 21
    TabOrder = 0
    Text = 'http://localhost:8080'
  end
  object edtApiKey: TEdit
    Left = 120
    Top = 56
    Width = 121
    Height = 21
    TabOrder = 1
    PasswordChar = '*'
    Text = 'MySecretApiKey'
  end
  object edtInstanceName: TEdit
    Left = 120
    Top = 88
    Width = 121
    Height = 21
    TabOrder = 2
    Text = 'my-phone'
  end
  object edtDestination: TEdit
    Left = 120
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 3
    Text = '1234567890'
  end
  object edtMessage: TEdit
    Left = 120
    Top = 152
    Width = 280
    Height = 21
    TabOrder = 4
    Text = 'Hello from Delphi!'
  end
  object edtFilePath: TEdit
    Left = 120
    Top = 184
    Width = 280
    Height = 21
    TabOrder = 5
    Text = 'C:\path\to\your\dummy.pdf'
  end
  object btnSendText: TButton
    Left = 120
    Top = 224
    Width = 121
    Height = 25
    Caption = 'Send Text Message'
    TabOrder = 6
    OnClick = btnSendTextClick
  end
  object btnSendFile: TButton
    Left = 280
    Top = 224
    Width = 121
    Height = 25
    Caption = 'Send PDF File'
    TabOrder = 7
    OnClick = btnSendFileClick
  end
  object lblBaseUrl: TLabel
    Left = 24
    Top = 24
    Width = 51
    Height = 13
    Caption = 'Base URL:'
  end
  object lblApiKey: TLabel
    Left = 24
    Top = 56
    Width = 45
    Height = 13
    Caption = 'API Key:'
  end
  object lblInstanceName: TLabel
    Left = 24
    Top = 88
    Width = 79
    Height = 13
    Caption = 'Instance Name:'
  end
  object lblDestination: TLabel
    Left = 24
    Top = 120
    Width = 57
    Height = 13
    Caption = 'Destination:'
  end
  object lblMessage: TLabel
    Left = 24
    Top = 152
    Width = 47
    Height = 13
    Caption = 'Message:'
  end
  object lblFilePath: TLabel
    Left = 24
    Top = 184
    Width = 45
    Height = 13
    Caption = 'File Path:'
  end
end
