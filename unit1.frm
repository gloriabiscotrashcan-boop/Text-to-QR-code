object frmMain: TfrmMain
  Left = 270
  Height = 74
  Top = 142
  Width = 398
  Caption = 'Make QR code'
  ClientHeight = 74
  ClientWidth = 398
  KeyPreview = True
  LCLVersion = '8.8'
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  object edtInput: TEdit
    Left = 16
    Height = 23
    Top = 16
    Width = 368
    TabOrder = 0
    OnKeyDown = edtInputKeyDown
  end
  object lblInstruction: TLabel
    Left = 88
    Height = 15
    Top = 48
    Width = 220
    Caption = 'Type QR code and press <enter> to create'
  end
end
