pageextension 50087 "AMC Bin Content" extends "Bin Content"
{
    actions
    {
        addfirst(Processing)
        {
            action(LotNoinfo)
            {
                Image = LotInfo;
                ApplicationArea = All;
                Caption = 'Lot No. Information';
                RunObject = page "Lot No. Information List";
                RunPageLink = "Item No." = FIELD("Item No."),
                              "Variant Code" = FIELD("Variant Code"),
                              "Location Filter" = FIELD("Location Code"),
                              "Bin Filter" = FIELD("Bin Code"), 
                              "AMC Bin Inventory" = FILTER(> 0);
            }
        }
    }
}
