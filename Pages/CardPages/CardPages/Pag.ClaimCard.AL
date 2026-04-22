page 50124 "NOVA Claim Card"
{
    PageType = Card;
    SourceTable = "NOVA Claim Entry";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Claim No."; Rec."Claim No.")
                {
                    Editable = false;
                }
                field("Deal ID"; Rec."Deal ID")
                {
                    TableRelation = "NOVA Deal Header"."Deal ID";
                    DrillDown = true;
                    Editable = IsEditable;
                    trigger OnDrillDown()
                    var
                        Deal: Record "NOVA Deal Header";
                    begin
                        if Deal.Get(Rec."Deal ID") then
                            Page.Run(Page::"NOVA Deal Card", Deal);
                    end;

                }
                field("Claim Type"; Rec."Claim Type")
                {
                    Editable = IsEditable;
                }
                field("Raised By"; Rec."Raised By")
                {
                    Editable = IsEditable;
                }
                field("Raised Date"; Rec."Raised Date")
                {
                    Editable = IsEditable;
                }
                field(Status; Rec.Status)
                {
                    Editable = IsEditable;
                }
            }

            group(Details)
            {
                field(Description; Rec.Description)
                {
                    multiline = true;
                    Editable = IsEditable;
                }
                field("Deal Line No."; Rec."Deal Line No.")
                {
                    Editable = IsEditable;
                }
                field("Shipping Control No."; Rec."Shipping Control No.")
                {
                    Editable = IsEditable;
                }
            }

            group(Financials)
            {
                field("Claim Amount (USD)"; Rec."Claim Amount (USD)")
                {
                    Editable = IsEditable;
                }
                field("Claim Currency"; Rec."Claim Currency")
                {
                    Editable = IsEditable;
                }
                field("Settlement Amount (USD)"; Rec."Settlement Amount (USD)")
                {
                    Editable = IsEditable;
                }
                field("Impact on Profitability"; Rec."Impact on Profitability")
                {
                    Editable = IsEditable;
                }
            }

            group(Resolution)
            {
                field("Resolution Date"; Rec."Resolution Date")
                {
                    Editable = IsEditable;
                }
                field("Resolution Notes"; Rec."Resolution Notes")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    RowSpan = 10;
                    Editable = IsEditable;
                }
                field("Responsible Person"; Rec."Responsible Person")
                {
                    Editable = IsEditable;
                }
                field(Closed; Rec.Closed)
                {
                    Editable = IsEditable;
                }
            }

            group(Attachments)
            {
                field("Evidence Document URL"; Rec."Evidence Document URL") { }
            }
        }

        area(factboxes)
        {
            part("Deal Attachments"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Deal Attachments';
                SubPageLink = "Table ID" = CONST(Database::"NOVA Deal Header"),
                      "No." = FIELD("Deal ID");
            }


        }
    }
    var
        IsEditable: Boolean;

    trigger OnAfterGetRecord()
    begin
        SetEditable();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IsEditable := true;
    end;

    local procedure SetEditable()
    begin
        // Allow editing for new record
        if Rec."Claim No." = '' then begin
            IsEditable := true;
            exit;
        end;

        //  Lock when Resolved
        if Rec.Status = Rec.Status::Resolved then
            IsEditable := false
        else
            IsEditable := true;
    end;
}