object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'WPP4Delphi Demo'
  ClientHeight = 450
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object imgQRCode: TImage
    Left = 24
    Top = 24
    Width = 200
    Height = 200
    Stretch = True
  end
  object edtDestination: TEdit
    Left = 24
    Top = 264
    Width = 121
    Height = 21
    TabOrder = 0
    Text = '21891...'
  end
  object edtMessage: TEdit
    Left = 24
    Top = 304
    Width = 280
    Height = 21
    TabOrder = 1
    Text = 'Hello from WPP4Delphi!'
  end
  object btnSendText: TButton
    Left = 320
    Top = 302
    Width = 121
    Height = 25
    Caption = 'Send Text'
    TabOrder = 2
    OnClick = btnSendTextClick
  end
  object btnStart: TButton
    Left = 24
    Top = 224
    Width = 75
    Height = 25
    Caption = 'Start'
    TabOrder = 3
    OnClick = btnStartClick
  end
  object mmLog: TMemo
    Left = 240
    Top = 24
    Width = 337
    Height = 200
    Lines.Strings = (
      'Logs:')
    ScrollBars = ssVertical
    TabOrder = 4
  end
  object WPPClient: TWPP4DelphiClient
    OnGetQRCodeInBase64 = WPPClientGetQRCodeInBase64
    OnStatusSession = WPPClientStatusSession
    Left = 520
    Top = 384
  end
  object edtFilePath: TEdit
    Left = 24
    Top = 344
    Width = 280
    Height = 21
    TabOrder = 5
    Text = 'C:\path\to\your\dummy.pdf'
  end
  object btnSendFile: TButton
    Left = 320
    Top = 342
    Width = 121
    Height = 25
    Caption = 'Send PDF File'
    TabOrder = 6
    OnClick = btnSendFileClick
  end
end
