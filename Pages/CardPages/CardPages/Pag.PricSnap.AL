page 50125 "NOVA Pricing Snapshot Card"
{
    PageType = Card;
    SourceTable = "NOVA Pricing Snapshot";
    Caption = 'Pricing Snapshot';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {

            group(General)
            {
                Caption = 'General';

                field("Snapshot No."; Rec."Snapshot No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Deal ID"; Rec."Deal ID")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    trigger OnDrillDown()
                    var
                        Deal: Record "NOVA Deal Header";
                    begin
                        if Deal.Get(Rec."Deal ID") then
                            Page.Run(Page::"NOVA Deal Card", Deal);
                    end;

                    trigger OnValidate()
                    var
                        DealLine: Record "NOVA Deal Line";
                        LineCount: Integer;
                    begin
                        Rec."Product Code" := '';
                        Rec."Product Description" := '';

                        if Rec."Deal ID" = '' then begin
                            CurrPage.Update(false);
                            exit;
                        end;

                        DealLine.Reset();
                        DealLine.SetRange("Deal ID", Rec."Deal ID");
                        LineCount := DealLine.Count();

                        if LineCount = 1 then begin
                            DealLine.FindFirst();
                            Rec."Product Code" := DealLine."Item No.";
                            Rec."Product Description" := DealLine."Item Description";
                        end else if LineCount > 1 then begin
                            Message('Deal %1 has %2 products. Please select a product from the Product field.', Rec."Deal ID", LineCount);
                        end;

                        CurrPage.Update(false);
                    end;
                }



                field("Snapshot Date/Time"; Rec."Snapshot Date")
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Product Code"; Rec."Product Description")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Caption = 'Product';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DealLine: Record "NOVA Deal Line";
                        DealLineList: Page "NOVA Deal Line List";
                    begin
                        if Rec."Deal ID" = '' then begin
                            Message('Please select a Deal ID first.');
                            exit(false);
                        end;

                        DealLine.Reset();
                        DealLine.SetRange("Deal ID", Rec."Deal ID");

                        if not DealLine.FindFirst() then begin
                            Message('No products found for Deal ID %1.', Rec."Deal ID");
                            exit(false);
                        end;

                        DealLineList.SetTableView(DealLine);
                        DealLineList.LookupMode(true);

                        if DealLineList.RunModal() = Action::LookupOK then begin
                            DealLineList.GetRecord(DealLine);
                            Rec."Product Code" := DealLine."Item No.";
                            Rec."Product Description" := DealLine."Item Description";
                            Text := DealLine."Item Description";
                            CurrPage.Update(false);
                            exit(true);
                        end;

                        exit(false);
                    end;
                }

            }


            group(Costing)
            {
                Caption = 'Costing';

                field("Supplier Unit Cost"; Rec."Supplier Unit Cost")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }



                field("Total Logistics Cost"; Rec."Total Logistics Cost")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("Markup %"; Rec."Markup %")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                }

                field("Payment-term Interest %"; Rec."Payment-term Interest %")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                }

                field("Misc Cost"; Rec."Misc Cost")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    trigger OnValidate()
                    begin
                        // This ensures the price updates if the user changes the 300 to something else
                        CalculateSalesPrice();
                    end;

                }
            }


            group(Result)
            {
                Caption = 'Result';

                field("Customer Sales Price"; Rec."Customer Sales Price")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                }
                field("Net Profitability"; Rec."Net Profitability")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                }

                field("Margin %"; Rec."Margin %")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                }
            }


            group(Approval)
            {
                Caption = 'Approval';

                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;

                }

                field("Approver ID"; Rec."Approver ID")
                {
                    ApplicationArea = All;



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

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // Always allow editing when creating a new record
        IsEditable := true;
        Rec."Misc Cost" := 300; // Assigns the default whole number
        CalculateSalesPrice();  // Initial calculation
    end;


    local procedure SetEditable()
    begin
        // New record → editable
        if Rec.IsTemporary or (Rec."Snapshot No." = '') then begin
            IsEditable := true;
            exit;
        end;

        // Editable statuses
        if (Rec."Approval Status" = Rec."Approval Status"::Pending) or
           (Rec."Approval Status" = Rec."Approval Status"::Rejected) then begin
            IsEditable := true;
            exit;
        end;

        // Lock when approved
        if Rec."Approval Status" = Rec."Approval Status"::Approved then
            IsEditable := false
        else
            IsEditable := true;
    end;

    local procedure CalculateSalesPrice()
    var
        BaseCost: Decimal;
        MarkupAmount: Decimal;
        InterestAmount: Decimal;
    begin
        // 1. Sum up the raw costs
        BaseCost := Rec."Supplier Unit Cost" + Rec."Total Logistics Cost" + Rec."Misc Cost";

        MarkupAmount := (Rec."Markup %" / 100);
        InterestAmount := (Rec."Payment-term Interest %" / 100);

        Rec."Customer Sales Price" :=
        BaseCost + MarkupAmount + InterestAmount;


        // 5. Refresh the UI
        CurrPage.Update(false);
    end;



}

