page 50106 "NOVA Shipping List"
{
    PageType = List;
    SourceTable = "NOVA Shipping Control";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Shipping Control';
    SourceTableView = sorting("Shipping Control No.") order(descending);

    CardPageId = "NOVA Shipping Card";

    Editable = false; //(disables grid editing)

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shipping Control No."; Rec."Shipping Control No.")
                {
                    ApplicationArea = All;
                    DrillDown = true;
                    DrillDownPageId = "NOVA Shipping Card";
                }
                field("Deal ID"; Rec."Deal ID") { }
                field("Shipment No."; Rec."Shipment No.") { }
                field("Shipment Status"; Rec."Shipment Status") { }
                field(ETD; Rec.ETD) { }
                field(ETA; Rec.ETA) { }
            }
        }
    }
}
