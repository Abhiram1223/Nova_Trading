page 50104 "NOVA Claim List"
{
    PageType = List;
    SourceTable = "NOVA Claim Entry";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "NOVA Claim Card";
    Caption = 'NOVA Claim';
    SourceTableView = sorting("Claim No.") order(descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Claim No."; Rec."Claim No.") { }
                field("Deal ID"; Rec."Deal ID") { }
                field("Claim Type"; Rec."Claim Type") { }
                field("Raised By"; Rec."Raised By") { }
                field("Raised Date"; Rec."Raised Date") { }
                field(Status; Rec.Status) { }
                field("Claim Amount (USD)"; Rec."Claim Amount (USD)") { }
                field(Closed; Rec.Closed) { }
            }
        }
    }
}