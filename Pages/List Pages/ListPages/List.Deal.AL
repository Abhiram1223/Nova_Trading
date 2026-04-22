page 50101 "NOVA Deal List"
{
    PageType = List;
    SourceTable = "NOVA Deal Header";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "NOVA Deal Card";
    Caption = 'Nova Deal';
    SourceTableView = sorting("Deal ID") order(descending);
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Deal ID"; Rec."Deal ID") { }
                field("Deal Type"; Rec."Deal Type") { }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.") { }
                field(Status; Rec.Status) { }
                field("Currency Code"; Rec."Currency Code") { }
                field("Payment Terms Code"; Rec."Payment Terms Code") { }
            }
        }
    }
}