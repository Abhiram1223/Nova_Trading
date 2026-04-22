page 50148 "NOVA Shipping List Part"
{
    PageType = ListPart;
    SourceTable = "NOVA Shipping Control";
    ApplicationArea = All;
    Caption = 'Shipping Control Lines';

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

                field("Shipment No."; Rec."Shipment No.") { }
                field("Shipment Status"; Rec."Shipment Status") { }
            }
        }
    }
}