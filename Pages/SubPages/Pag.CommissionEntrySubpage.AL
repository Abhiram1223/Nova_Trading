page 50149 "NOVA Commission Entry Subpage"
{
    PageType = ListPart;
    SourceTable = "NOVA Commission Entry";
    Caption = 'Commission Entries';
    AutoSplitKey = true;
    Editable = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Deal ID"; Rec."Deal ID")
                {
                    ApplicationArea = All;
                    Visible = false;  // Hidden because it's linked from parent
                }
                field("Commission Base Amount"; Rec."Commission Base Amount")
                {
                    ApplicationArea = All;
                }
                field("NOVA Share %"; Rec."NOVA Share %")
                {
                    ApplicationArea = All;
                }
                field("Commission Amount"; Rec."Commission Amount")
                {
                    ApplicationArea = All;
                    Style = Strong;
                }
                field("Commission Invoice No."; Rec."Commission Invoice No.")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Deal ID" := GetDealIDFromParent();  // Auto fill Deal ID from parent Deal Card
    end;

    local procedure GetDealIDFromParent(): Code[20]
    var
        DealHeader: Record "NOVA Deal Header";
    begin
        // This will get the Deal ID from the parent page (Deal Card)
        if CurrPage.LookupMode then
            exit('');

        // Try to get from parent page if possible (optional enhancement)
        exit(''); // You can enhance this later with CurrPage.GetParent()
    end;
}