page 50127 "NOVA Commission Entry Card"
{
    PageType = Card;
    SourceTable = "NOVA Commission Entry";
    ApplicationArea = All;
    Caption = 'Commission Entry';

    layout
    {
        area(content)
        {
            //  GENERAL
            group(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Deal ID"; Rec."Deal ID")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    LookupPageId = "NOVA Deal List";
                    trigger OnDrillDown()
                    var
                        Deal: Record "NOVA Deal Header";
                    begin
                        if Deal.Get(Rec."Deal ID") then
                            Page.Run(Page::"NOVA Deal Card", Deal);
                    end;
                }

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
            }

            //  CALCULATION
            group(Calculation)
            {
                field("Commission Base Amount"; Rec."Commission Base Amount")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("NOVA Share %"; Rec."NOVA Share %")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("Commission Amount"; Rec."Commission Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }

            //  POSTING
            group(Posting)
            {
                field("Commission Invoice No."; Rec."Commission Invoice No.")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }
            }

            // AUDIT
            group(Audit)
            {
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    //  VARIABLES
    var
        IsEditable: Boolean;

    //  TRIGGERS

    trigger OnAfterGetRecord()
    begin
        SetEditable();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IsEditable := true;
    end;

    //  LOGIC
    local procedure SetEditable()
    begin
        // Allow editing for new record
        if Rec."Entry No." = '' then begin
            IsEditable := true;
            exit;
        end;

        // LOCK WHEN PAID
        if Rec.Status = Rec.Status::Paid then
            IsEditable := false
        else
            IsEditable := true;
    end;
}



