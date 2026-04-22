page 50103 "Supplier Quote"
{
    PageType = List;
    SourceTable = "NOVA Supplier Quote";
    ApplicationArea = All;
    CardPageId = "NOVA Supplier Quote Card";
    UsageCategory = Lists;
    SourceTableView = sorting("Quote No.") order(descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Quote No."; Rec."Quote No.") { }
                field("Deal ID"; Rec."Deal ID") { }
                field("Supplier No."; Rec."Supplier No.") { }
                field("Supplier Name"; Rec."Supplier Name") { }
                field("Unit Price"; Rec."Unit Price") { }
                field("Validity Date"; Rec."Validity Date") { }
                field(Selected; Rec.Selected) { }
            }
        }
    }
}