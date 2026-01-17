object frmQRcode: TfrmQRcode
  Left = 270
  Height = 240
  Top = 142
  Width = 320
  Caption = 'Show QR code'
  ClientHeight = 240
  ClientWidth = 320
  KeyPreview = True
  LCLVersion = '8.8'
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnResize = FormResize
  object aQRcode: TBarcodeQR
    Left = 8
    Height = 66
    Top = 8
    Width = 66
    StrictSize = False
    ParentColor = False
    Text = 'dsfasgd adgf d agafd gfda dgfdsa dfsaf fdsa d'
  end
end
