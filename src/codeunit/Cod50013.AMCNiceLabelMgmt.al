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

        SendPrintRequest(Label."Label File Path", Quantity, ItemNo, Item.Description);
    end;

    procedure PrintSampleLabel()
    var
        Label: Record "AMC Label";
        NoLabelErr: Label 'No AMC Label with a Label File Path was found. Set up at least one label first.';
        SuccessMsg: Label 'Sample label was sent to printer %1 using label file %2.';
        SetupPrinter: Text[100];
    begin
        Label.SetFilter("Label File Path", '<>%1', '');
        if not Label.FindFirst() then
            Error(NoLabelErr);

        SetupPrinter := GetSetupPrinterName();
        SendPrintRequest(Label."Label File Path", 1, 'SAMPLE-001', 'NiceLabel test printout from Business Central');
        Message(SuccessMsg, SetupPrinter, Label."Label File Path");
    end;

    local procedure SendPrintRequest(LabelPath: Text; Copies: Integer; ItemNo: Code[20]; ItemDescription: Text[100])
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
        ConnectionErrLbl: Label 'Could not connect to the NiceLabel integration service at %1.';
    begin
        SalesSetup.Get();
        SalesSetup.TestField("AMC NiceLabel API Url");
        SalesSetup.TestField(SalesSetup."AMC NiceLabel Printer Name");

        if Copies <= 0 then
            Copies := 1;

        JsonObject.Add('printerName', SalesSetup."AMC NiceLabel Printer Name");
        JsonObject.Add('labelPath', LabelPath);
        JsonObject.Add('copies', Copies);
        JsonObject.Add('ItemNumber', ItemNo);
        JsonObject.Add('ItemDesc', ItemDescription);
        JsonObject.WriteTo(JsonBody);

        Content.WriteFrom(JsonBody);                 // was missing: the body was never sent
        Content.GetHeaders(ContentHeaders);
        if ContentHeaders.Contains('Content-Type') then
            ContentHeaders.Remove('Content-Type');
        ContentHeaders.Add('Content-Type', 'application/json');

        Client.Timeout(30000);

        if not Client.Post(SalesSetup."AMC NiceLabel API Url", Content, ResponseMessage) then
            Error(ConnectionErrLbl, SalesSetup."AMC NiceLabel API Url");

        ResponseMessage.Content.ReadAs(ResponseText);
        if not ResponseMessage.IsSuccessStatusCode() then
            Error(ResponseErrLbl, ResponseMessage.HttpStatusCode(), ResponseText);
    end;

    local procedure GetSetupPrinterName(): Text[100]
    var
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        SalesSetup.Get();
        exit(SalesSetup."AMC NiceLabel Printer Name");
    end;
}