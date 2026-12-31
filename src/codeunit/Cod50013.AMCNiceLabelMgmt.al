codeunit 50013 "AMC NiceLabel Mgmt."
{
    procedure PrintPOLabel(ProdOrder: Record "Production Order")
    var
        Item: Record Item;
        ProdOrderLine: Record "Prod. Order Line";
        ReservEntry: Record "Reservation Entry";
    begin
        if (ProdOrder."Source Type" <> ProdOrder."Source Type"::Item) or (ProdOrder."Source No." = '') then
            exit;

        Item.Get(ProdOrder."Source No.");

        ProdOrderLine.Reset();
        ProdOrderLine.SetRange("Prod. Order No.", ProdOrder."No.");
        ProdOrderLine.SetRange("Item No.", ProdOrder."Source No.");
        if ProdOrderLine.FindFirst() then begin
            ReservEntry.Reset();
            ReservEntry.SetRange("Item No.", ProdOrderLine."Item No.");
            ReservEntry.SetRange("Source ID", ProdOrderLine."Prod. Order No.");
            ReservEntry.SetRange("Source Prod. Order Line", ProdOrderLine."Line No.");
            if not ReservEntry.FindFirst() then
                ReservEntry.Init();

            SendPrintRequest(Item,
                             ProdOrder.Quantity,
                             ProdOrder.Description,
                             Format(ProdOrder."Creation Date"),
                             ProdOrder."No.",
                             Format(ReservEntry."Expiration Date"),
                             ReservEntry."Lot No.",
                             ProdOrderLine."Unit of Measure Code",
                             ProdOrderLine."Variant Code");
        end;
    end;

    procedure PrintILELabel(ItemLedgEntry: Record "Item Ledger Entry")
    var
        Item: Record Item;
    begin
        Item.Get(ItemLedgEntry."Item No.");
        SendPrintRequest(Item,
                         ItemLedgEntry.Quantity,
                         ItemLedgEntry.Description,
                         Format(ItemLedgEntry."Posting Date"),
                         ItemLedgEntry."Document No.",
                         Format(ItemLedgEntry."Expiration Date"),
                         ItemLedgEntry."Lot No.",
                         ItemLedgEntry."Unit of Measure Code",
                         ItemLedgEntry."Variant Code");
    end;

    local procedure SendPrintRequest(Item: Record Item; Qty: Decimal; LineDesc: Text; ProdDateTxt: Text; DocumentNo: Code[20];
                                     LotExpDate: Text; LotNo: Code[20]; UoMCode: Code[20]; VariantCode: Code[20])
    var
        SalesSetup: Record "Sales & Receivables Setup";
        Label: Record "AMC Label";
        ItemTranslation: Record "Item Translation";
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
        Label.Get(Item."AMC Item Label Code");
        Label.TestField("Label File Path");

        SalesSetup.Get();
        SalesSetup.TestField("AMC NiceLabel API Url");
        SalesSetup.TestField(SalesSetup."AMC NiceLabel Printer Name");

        if not ItemTranslation.Get(Item."No.", 'ENG') then
            ItemTranslation.Init();

        if Qty <= 0 then
            Qty := 1;

        JsonObject.Add('printerName', SalesSetup."AMC NiceLabel Printer Name");
        JsonObject.Add('labelPath', Label."Label File Path");
        JsonObject.Add('Qty', Qty);
        JsonObject.Add('ItemNo', Item."No.");
        JsonObject.Add('ItemDesc', Item.Description);
        JsonObject.Add('LabelDesc', Label.Description);
        JsonObject.Add('LabelDesc2', Label."Description 2");
        JsonObject.Add('PKWiU', Item."ITI PKWiU");
        JsonObject.Add('ItemPackUom', Item."AMC Pack Unit of Measure");
        JsonObject.Add('EDim2SMAK_ZAPACH', GetItemDimension(Item."No.", 'SMAK_ZAPACH', 2));
        JsonObject.Add('EDim2SWIADECTWO', GetItemDimension(Item."No.", 'SWIADECTWO', 2));
        JsonObject.Add('EDim2TEKSTURA', GetItemDimension(Item."No.", 'TEKSTURA', 2));
        JsonObject.Add('EDim2WILGOTNOSC', GetItemDimension(Item."No.", 'WILGOTNOSC', 2));
        JsonObject.Add('ItemBaseUom', Item."Base Unit of Measure");
        JsonObject.Add('ItemDesc2', Item."Description 2");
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
        JsonObject.Add('EDim1ALERGENY', GetItemDimension(Item."No.", 'ALERGENY', 1));
        JsonObject.Add('EDim1DOZOWANIE', GetItemDimension(Item."No.", 'DOZOWANIE', 1));
        JsonObject.Add('EDim1INDEKS_HACCP', GetItemDimension(Item."No.", 'INDEKS_HACCP', 1));
        JsonObject.Add('EDim1KOLOR', GetItemDimension(Item."No.", 'KOLOR', 1));
        JsonObject.Add('EDim1NACL', GetItemDimension(Item."No.", 'NACL', 1));
        JsonObject.Add('EDim1OPAKOWANIE', GetItemDimension(Item."No.", 'OPAKOWANIE', 1));
        JsonObject.Add('LineDescription', LineDesc);
        JsonObject.Add('QtyOnPallet', Item."AMC Units per Palet");
        JsonObject.Add('LotExpDate', LotExpDate);
        JsonObject.Add('LotNo', LotNo);
        JsonObject.Add('ExpLotNo', LotNo);
        JsonObject.Add('EanLotExpDate', LotExpDate);
        JsonObject.Add('Uom', UoMCode);
        JsonObject.Add('ItemUom', Item."Base Unit of Measure");
        JsonObject.Add('VariantCode', VariantCode);
        JsonObject.Add('ExpDate', LotExpDate);
        JsonObject.Add('ItemDescX', Item.Description);
        JsonObject.Add('ItemDesc_ENG', ItemTranslation.Description);
        JsonObject.Add('ItemDesc2_ENG', ItemTranslation."Description 2");
        JsonObject.Add('ItemShelfNo', Item."Shelf No.");

        if Item."AMC Units per Palet" <> 0 then
            JsonObject.Add('EANPalletQty', Round(Qty / Item."AMC Units per Palet", 0, '>'));

        //JsonObject.Add('UomFactor', UomFactor);
        //JsonObject.Add('BarCode', BarCode);
        //JsonObject.Add('Concatenate', Concatenate);
        //JsonObject.Add('Masa', Masa);

        JsonObject.Add('BaseQty', Item."AMC Qty per Unit");
        JsonObject.Add('VendorItemNo', Item."Vendor Item No.");
        JsonObject.Add('Ean2', Item.GTIN + LotExpDate + Format(Item."AMC Pack Quantity") + LotNo);
        JsonObject.Add('Ean6', Item.GTIN + LotExpDate + LotNo);
        JsonObject.Add('ItemEANPackQty', Item."AMC Pack Quantity");
        JsonObject.Add('DocumentNo', DocumentNo);
        JsonObject.Add('EANItemPackQty', Item."AMC Pack Quantity");
        JsonObject.Add('SKLAD', GetItemDimension(Item."No.", 'SKLAD', 1) + GetItemDimension(Item."No.", 'SKLAD', 2));
        JsonObject.Add('ProdDate', ProdDateTxt);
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
        ItemParameter: Record "AMC Item Parameter";
    begin
        if ItemParameter.Get(ItemNo, DimCode) then
            if Order = 1 then
                exit(ItemParameter."Text 1")
            else
                exit(ItemParameter."Text 2");

        exit('');
    end;
}