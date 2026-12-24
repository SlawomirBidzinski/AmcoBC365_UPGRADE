codeunit 50013 "AMC NiceLabel Mgmt."
{
    procedure PrintItemLabel(ItemNo: Code[20]; Quantity: Integer)
    var
        Item: Record Item;
        Label: Record "AMC Label";
    begin
        Item.Get(ItemNo);
        Item.TestField("AMC Item Label Code");
        Label.Get(Item."AMC Item Label Code");
        Label.TestField("Label File Path");

        SendPrintRequest(Label, Quantity, Item);
    end;

    local procedure SendPrintRequest(Label: Record "AMC Label"; Qty: Decimal; Item: Record Item)
    var
        SalesSetup: Record "Sales & Receivables Setup";
        Client: HttpClient;
        Content: HttpContent;
        ContentHeaders: HttpHeaders;
        ResponseMessage: HttpResponseMessage;
        JsonObject: JsonObject;
        JsonBody: Text;
        ResponseText: Text;
        ResponseErrLbl: Label 'Failed to print label. Status: %1. Response: %2';
        ConnectionErrLbl: Label 'Could not connect to the NiceLabel integration service at %1. Details: %2';
    begin
        SalesSetup.Get();
        SalesSetup.TestField("AMC NiceLabel API Url");
        SalesSetup.TestField(SalesSetup."AMC NiceLabel Printer Name");

        if Qty <= 0 then
            Qty := 1;

        JsonObject.Add('printerName', SalesSetup."AMC NiceLabel Printer Name");
        JsonObject.Add('labelPath', Label."Label File Path");
        JsonObject.Add('Qty', Qty);
        JsonObject.Add('ItemNo', Item."No.");
        JsonObject.Add('ItemDesc', Item.Description);
        JsonObject.Add('LabelDesc', Label.Description);
        JsonObject.Add('LabelDesc2', Label."Description 2");
        //JsonObject.Add('LineDescription', LineDescription);
        //JsonObject.Add('LotExpDate', LotExpDate);
        //JsonObject.Add('LotNo', LotNo);
        JsonObject.Add('PKWiU', Item."ITI PKWiU");
        //JsonObject.Add('QtyOnPallet', QtyOnPallet);
        //JsonObject.Add('Uom', Uom);
        //JsonObject.Add('UomFactor', UomFactor);
        //JsonObject.Add('VariantCode', VariantCode);
        //JsonObject.Add('VendorItemNo', VendorItemNo);
        JsonObject.Add('ItemPackUom', Item."AMC Pack Unit of Measure");
        //JsonObject.Add('ItemShelfNo', ItemShelfNo);
        //JsonObject.Add('ItemUom', ItemUom);
        JsonObject.Add('EDim2SMAK_ZAPACH', GetItemDimension(Item."No.", 'SMAK_ZAPACH', 2));
        JsonObject.Add('EDim2SWIADECTWO', GetItemDimension(Item."No.", 'SWIADECTWO', 2));
        JsonObject.Add('EDim2TEKSTURA', GetItemDimension(Item."No.", 'TEKSTURA', 2));
        JsonObject.Add('EDim2WILGOTNOSC', GetItemDimension(Item."No.", 'WILGOTNOSC', 2));
        //JsonObject.Add('ExpDate', ExpDate);
        //JsonObject.Add('ExpLotNo', ExpLotNo);
        JsonObject.Add('ItemBaseUom', Item."Base Unit of Measure");
        //JsonObject.Add('ItemDesc_ENG', ItemDesc_ENG);
        JsonObject.Add('ItemDesc2', Item."Description 2");
        //JsonObject.Add('ItemDesc2_ENG', ItemDesc2_ENG);
        //JsonObject.Add('ItemDescX', ItemDescX);
        //JsonObject.Add('ItemEANPackQty', ItemEANPackQty);
        JsonObject.Add('ItemGTIN', Item.GTIN);
        JsonObject.Add('ItemPackQty', Item."AMC Pack Quantity");
        JsonObject.Add('EDim1PRODUKT', GetItemDimension(Item."No.", 'PRODUKT', 1));
        JsonObject.Add('EDim1PRZEZNACZENIE', GetItemDimension(Item."No.", 'PRZEZNACZENIE', 1));
        JsonObject.Add('EDim1SKLAD', GetItemDimension(Item."No.", 'SKLAD', 1));
        JsonObject.Add('EDim1SMAK_ZAPACH', GetItemDimension(Item."No.", 'SMAK_ZAPACH', 1));
        JsonObject.Add('EDim1SWIADECTWO', GetItemDimension(Item."No.", 'SWIADECTWO', 1));
        JsonObject.Add('EDim1TEKSTURA', GetItemDimension(Item."No.", 'TEKSTURA', 1));
        JsonObject.Add('EDim1WILGOTNOSC', GetItemDimension(Item."No.", 'WILGOTNOSC', 1));
        JsonObject.Add('EDim2ALERGENY', GetItemDimension(Item."No.", 'ALERGENY', 2));
        JsonObject.Add('EDim2DOZOWANIE', GetItemDimension(Item."No.", 'DOZOWANIE', 2));
        JsonObject.Add('EDim2INDEKS_HACCP', GetItemDimension(Item."No.", 'INDEKS_HACCP', 2));
        JsonObject.Add('EDim2KOLOR', GetItemDimension(Item."No.", 'KOLOR', 2));
        JsonObject.Add('EDim2NACL', GetItemDimension(Item."No.", 'NACL', 2));
        JsonObject.Add('EDim2OPAKOWANIE', GetItemDimension(Item."No.", 'OPAKOWANIE', 2));
        JsonObject.Add('EDim2PRODUKT', GetItemDimension(Item."No.", 'PRODUKT', 2));
        JsonObject.Add('EDim2PRZEZNACZENIE', GetItemDimension(Item."No.", 'PRZEZNACZENIE', 2));
        JsonObject.Add('EDim2SKLAD', GetItemDimension(Item."No.", 'SKLAD', 2));
        //JsonObject.Add('BarCode', BarCode);
        //JsonObject.Add('BaseQty', BaseQty);
        //JsonObject.Add('Concatenate', Concatenate);
        //JsonObject.Add('DocumentNo', DocumentNo);
        //JsonObject.Add('EANItemPackQty', EANItemPackQty);
        //JsonObject.Add('EanLotExpDate', EanLotExpDate);
        //JsonObject.Add('EANPalletQty', EANPalletQty);
        JsonObject.Add('EDim1ALERGENY', GetItemDimension(Item."No.", 'ALERGENY', 1));
        JsonObject.Add('EDim1DOZOWANIE', GetItemDimension(Item."No.", 'DOZOWANIE', 1));
        JsonObject.Add('EDim1INDEKS_HACCP', GetItemDimension(Item."No.", 'INDEKS_HACCP', 1));
        JsonObject.Add('EDim1KOLOR', GetItemDimension(Item."No.", 'KOLOR', 1));
        JsonObject.Add('EDim1NACL', GetItemDimension(Item."No.", 'NACL', 1));
        JsonObject.Add('EDim1OPAKOWANIE', GetItemDimension(Item."No.", 'OPAKOWANIE', 1));
        //JsonObject.Add('Ean2', Ean2);
        //JsonObject.Add('Ean6', Ean6);
        //JsonObject.Add('Masa', Masa);
        //JsonObject.Add('SKLAD', Sklad);
        //Nice LabelJsonObject.Add('ProdDate', ProdDate);
        JsonObject.WriteTo(JsonBody);

        Content.WriteFrom(JsonBody);
        Content.GetHeaders(ContentHeaders);
        if ContentHeaders.Contains('Content-Type') then
            ContentHeaders.Remove('Content-Type');
        ContentHeaders.Add('Content-Type', 'application/json');

        Client.Timeout(30000);

        if not Client.Post(SalesSetup."AMC NiceLabel API Url", Content, ResponseMessage) then
            Error(ConnectionErrLbl, SalesSetup."AMC NiceLabel API Url", GetLastErrorText());

        ResponseMessage.Content.ReadAs(ResponseText);
        if not ResponseMessage.IsSuccessStatusCode() then
            Error(ResponseErrLbl, ResponseMessage.HttpStatusCode(), ResponseText);
    end;

    local procedure GetItemDimension(ItemNo: Code[20]; DimCode: Code[20]; Order: Integer): Text
    var
        ItemDimension: Record "AMC Item Dimension";
    begin
        if ItemDimension.Get(ItemNo, DimCode) then
            if Order = 1 then
                exit(ItemDimension."Dimension Text 1")
            else
                exit(ItemDimension."Dimension Text 2");

        exit('');
    end;
}