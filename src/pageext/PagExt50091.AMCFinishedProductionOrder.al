pageextension 50091 "AMC Finished Production Order" extends "Finished Production Order"
{
    actions
    {
        addlast(processing)
        {
            action(PrintNiceLabel)
            {
                Image = LaunchWeb;
                Caption = 'Print Nice Label';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ProdOrder: Record "Production Order";
                    PrintNiceLabel: Report "AMC Print Prod. Order Nice Lbl";
                begin
                    ProdOrder.Reset();
                    ProdOrder.SetRange(Status, Rec.Status);
                    ProdOrder.SetRange("No.", Rec."No.");

                    Clear(PrintNiceLabel);
                    PrintNiceLabel.SetTableView(ProdOrder);
                    PrintNiceLabel.RunModal();
                end;
            }
        }
    }
}
