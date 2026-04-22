page 50121 "NOVA Deal Card"
{
    PageType = Card;
    SourceTable = "NOVA Deal Header";
    ApplicationArea = All;
    UsageCategory = Documents;



    layout
    {
        area(content)
        {
            group(Group)
            {
                field("Deal ID"; Rec."Deal ID")
                {
                    Editable = false;
                }
                field("RFQ No."; Rec."RFQ NO.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    DrillDown = true;

                    trigger OnDrillDown()
                    var
                        RFQ: Record "NOVA RFQ Header";
                    begin
                        if RFQ.Get(Rec."RFQ No.") then
                            Page.Run(Page::"NOVA RFQ Card", RFQ);
                    end;

                }

                field("Deal Type"; Rec."Deal Type")
                {
                    ShowMandatory = true;
                    Editable = IsEditable;
                }

                // field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                // {
                //     ShowMandatory = true;
                //     Editable = IsEditable;
                // }

                // field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                // {
                //     Editable = IsEditable;
                // }

                field("Currency Code"; Rec."Currency Code")
                {
                    ShowMandatory = true;
                    Editable = IsEditable;
                }

                // field("Payment Terms Code"; Rec."Payment Terms Code")
                // {
                //     ShowMandatory = true;
                //     Editable = IsEditable;
                // }

                field(Status; Rec.Status)
                {
                    // Editable = IsEditable;
                    trigger OnValidate()
                    // begin
                    //     // Only when changing to Confirmed
                    //     if (Rec.Status = Rec.Status::Confirmed) and (xRec.Status <> Rec.Status) then begin

                    //         if Confirm('Do you want to run Pricing Engine?', false) then begin
                    //             Message('User selected YES');
                    //             //  later you can call your pricing logic here
                    //         end else begin
                    //             Message('User selected NO');
                    //         end;

                    //     end;
                    // end;
                    var
                        PricingSnapshot: Record "NOVA Pricing Snapshot";
                    begin
                        // Logic: Trigger when status becomes Confirmed
                        if (Rec.Status = Rec.Status::Confirmed) and (xRec.Status <> Rec.Status) then begin
                            if Confirm('Do you want to run Pricing Engine?', false) then begin

                                PricingSnapshot.SetRange("Deal ID", Rec."Deal ID");
                                if PricingSnapshot.FindSet() then begin
                                    repeat
                                        // This calls a central calculation method
                                        PricingSnapshot.CalculateSalesPrice();
                                        PricingSnapshot.Modify();
                                    until PricingSnapshot.Next() = 0;
                                    Message('Pricing Engine execution complete for all product lines.');
                                end;

                            end;
                        end;
                    end;
                }

                field(Incoterm; Rec.Incoterm)
                {
                    ShowMandatory = true;
                    Editable = IsEditable;
                }

                field("Destination Port/City"; Rec."Destination Port/City")
                {
                    ShowMandatory = true;
                    Editable = IsEditable;
                }

                // field("Total Volume (KG)"; Rec."Total Volume (KG)")
                // {
                //     Editable = IsEditable;
                // }

                // field("Pricing Snapshot No."; Rec."Pricing Snapshot No.")
                // {
                //     Editable = IsEditable;
                // }

                field("Credit Approval Status"; Rec."Credit Approval Status")
                {
                    // Editable = IsEditable;
                }

                field("Credit Limit at Confirmation"; Rec."Credit Limit at Confirmation")
                {
                    ShowMandatory = true;
                    Editable = IsEditable;
                }

                field("Created Date/Time"; Rec."Created Date/Time")
                {
                    Editable = false;
                }

                field("Created By"; Rec."Created By")
                {
                    Editable = false;
                }

                // field("SharePoint Folder URL"; Rec."SharePoint Folder URL")
                // { }
            }

            part(DealLines; "NOVA Deal Line Subpage")
            {
                Caption = 'Product Lines';
                SubPageLink = "Deal ID" = field("Deal ID");

            }
            part(SupplierQuotes; "NOVA Supplier Quote Subpage")
            {
                Caption = 'Supplier Quote Lines';
                SubPageLink = "Deal ID" = field("Deal ID");
            }
            part(Claims; "NOVA Claim Subpage")
            {
                Caption = 'Claim Lines';
                SubPageLink = "Deal ID" = field("Deal ID");
            }
            part(Shipments; "NOVA Shipping List Part")
            {
                Caption = 'Shipment Lines';
                SubPageLink = "Deal ID" = field("Deal ID");
            }
            part(CommisisonEntries; "NOVA Commission Entry Subpage")
            {
                Caption = 'Commission Entries';
                SubPageLink = "Deal ID" = field("Deal ID");
            }





        }
        area(FactBoxes)
        {
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;

                SubPageLink =
                "Table ID" = CONST(Database::"NOVA Deal Header"), // change per page
                "No." = FIELD("Deal ID");
                caption = 'Document Attachments';
                // "Document Type" = CONST("NOVA Type Ext");

            }

        }
    }
    actions
    {
        area(Processing)
        {
            // action(SelectsupplierQuote)
            // {
            //     Caption = 'Next Page';
            //     ApplicationArea = All;
            //     Image = LinkAccount;

            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
            //         SupplierQuote: Record "NOVA Supplier Quote";
            //         SupplierQuotePage: Page "Supplier Quote";
            //     begin

            //         // Open lookup page
            //         if SupplierQuotePage.RunModal() = Action::LookupOK then begin
            //             SupplierQuotePage.GetRecord(SupplierQuote);


            //         end;
            //     end;

            // }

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
        // Always allow editing when creating a new record
        IsEditable := true;
    end;

    local procedure SetEditable()
    begin
        // If this is a new record (not yet inserted), keep editable
        if Rec.IsTemporary or (Rec."Deal ID" = '') then begin
            IsEditable := true;
            exit;
        end;

        // Allow edit when in draft-like statuses
        if (Rec.Status = Rec.Status::ChooseStatus) or
           (Rec.Status = Rec.Status::Draft) or
           (Rec.Status = Rec.Status::PendingApproval) then begin
            IsEditable := true;
            exit;
        end;

        // Lock fields for these statuses
        if (Rec.Status = Rec.Status::Approved) or
           (Rec.Status = Rec.Status::Confirmed) or
           (Rec.Status = Rec.Status::InExecution) or
           (Rec.Status = Rec.Status::Shipped) or
           (Rec.Status = Rec.Status::Invoiced) or
           (Rec.Status = Rec.Status::Closed) then
            IsEditable := false
        else
            IsEditable := true;
    end;



}