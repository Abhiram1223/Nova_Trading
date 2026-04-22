page 50126 "NOVA Shipping Card"
{
    PageType = Card;
    SourceTable = "NOVA Shipping Control";
    Caption = 'Shipping Control';
    ApplicationArea = All;
    UsageCategory = Documents;


    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field("Shipping Control No."; Rec."Shipping Control No.")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("Deal ID"; Rec."Deal ID")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    TableRelation = "NOVA Deal Header";



                    trigger OnDrillDown()
                    var
                        Deal: Record "NOVA Deal Header";
                    begin
                        if Deal.Get(Rec."Deal ID") then
                            Page.Run(Page::"NOVA Deal Card", Deal);
                    end;
                }

                field("Shipment No."; Rec."Shipment No.")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field(ETD; Rec.ETD)
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field(ETA; Rec.ETA)
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("Shipment Status"; Rec."Shipment Status")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                }
            }

            group("Documents")
            {
                Caption = 'Documents';

                field("Draft BL Received"; Rec."Draft BL Received")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("Final BL Received"; Rec."Final BL Received")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("COA Received"; Rec."COA Received")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }
            }

            group("Additional Notes")
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    Editable = IsEditable;
                }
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

    //  VERY IMPORTANT (FOR NEW RECORD)
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IsEditable := true;
    end;

    //  FINAL LOGIC
    local procedure SetEditable()
    begin
        // Allow editing for new record
        if Rec."Shipping Control No." = '' then begin
            IsEditable := true;
            exit;
        end;

        // Lock only when completed
        if Rec."Shipment Status" = Rec."Shipment Status"::DocumentsComplete then
            IsEditable := false
        else
            IsEditable := true;
    end;
}


