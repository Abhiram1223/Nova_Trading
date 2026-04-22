page 50145 "NOVA RFQ Subpage"
{
    PageType = ListPart;
    SourceTable = "Item";
    Caption = 'RFQ Lines';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."No.") { }
                field(Description; Rec.Description) { }

            }
        }
    }
}