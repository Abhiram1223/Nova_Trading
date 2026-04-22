page 50144 "NOVA Claim Subpage"
{
    PageType = ListPart;
    SourceTable = "NOVA Claim Entry";
    ApplicationArea = All;
    SourceTableView = sorting("Claim No.") order(descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Claim No."; Rec."Claim No.")
                {
                    DrillDown = true;

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"NOVA Claim Card", Rec);
                    end;
                }
                field("Claim Type"; Rec."Claim Type") { }
                field(Status; Rec.Status) { StyleExpr = StatusStyle; }
                field("Claim Amount (USD)"; Rec."Claim Amount (USD)") { }
                field("Raised Date"; Rec."Raised Date") { }
            }
        }
    }
    var
        StatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Resolved:
                StatusStyle := 'Favorable'; // Green

            Rec.Status::Escalated:
                StatusStyle := 'Unfavorable'; // Red

            else
                StatusStyle := '';
        end;
    end;
}