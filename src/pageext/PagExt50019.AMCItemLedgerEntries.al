pageextension 50019 "AMC Item Ledger Entries" extends "Item Ledger Entries"
{
    layout
    {
        addafter(Description)
        {
            field("AMC QC Status"; Rec."AMC QC Status")
            {
                ApplicationArea = All;
                StyleExpr = QCStyle;
            }
        }
        modify("Lot No.")
        {
            Visible = false;
        }
    }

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
                    ItemLedgEntry: Record "Item Ledger Entry";
                    PrintNiceLabel: Report "AMC Print ILE Nice Lbl";
                begin
                    ItemLedgEntry.Reset();
                    ItemLedgEntry.SetRange("Entry No.", Rec."Entry No.");

                    Clear(PrintNiceLabel);
                    PrintNiceLabel.SetTableView(ItemLedgEntry);
                    PrintNiceLabel.RunModal();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        QCStatus: Record "AMC QC Status";
    begin
        QCStyle := Format(PageStyle::None);
        if QCStatus.Get(Rec."AMC QC Status") then
            QCStyle := QCStatus.GetStatusStyle();
    end;

    var
        QCStyle: Text;
}
