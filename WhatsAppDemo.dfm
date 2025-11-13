object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'WhatsApp Demo'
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
  object edtUser: TEdit
    Left = 120
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 0
    Text = 'YourUser'
  end
  object edtPassword: TEdit
    Left = 120
    Top = 56
    Width = 121
    Height = 21
    TabOrder = 1
    PasswordChar = '*'
    Text = 'YourPassword'
  end
  object edtPlatformId: TEdit
    Left = 120
    Top = 88
    Width = 121
    Height = 21
    TabOrder = 2
    Text = 'YourPlatformId'
  end
  object edtDestination: TEdit
    Left = 120
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 3
    Text = '34600000000'
  end
  object edtMessage: TEdit
    Left = 120
    Top = 152
    Width = 280
    Height = 21
    TabOrder = 4
    Text = 'Hello from Delphi!'
  end
  object edtFileUrl: TEdit
    Left = 120
    Top = 184
    Width = 280
    Height = 21
    TabOrder = 5
    Text = 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf'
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
  object lblUser: TLabel
    Left = 24
    Top = 24
    Width = 27
    Height = 13
    Caption = 'User:'
  end
  object lblPassword: TLabel
    Left = 24
    Top = 56
    Width = 50
    Height = 13
    Caption = 'Password:'
  end
  object lblPlatformId: TLabel
    Left = 24
    Top = 88
    Width = 56
    Height = 13
    Caption = 'Platform ID:'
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
  object lblFileUrl: TLabel
    Left = 24
    Top = 184
    Width = 45
    Height = 13
    Caption = 'File URL:'
  end
end
