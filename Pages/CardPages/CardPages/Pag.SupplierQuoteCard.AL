page 50123 "NOVA Supplier Quote Card"
{
    PageType = Card;
    SourceTable = "NOVA Supplier Quote";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Quote No."; Rec."Quote No.") { Editable = false; }
                field("Deal ID"; Rec."Deal ID")
                {
                    ApplicationArea = All;
                    DrillDown = true;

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
                        // Clear existing product when Deal ID changes
                        Rec."Product Code" := '';
                        Rec."Product Description" := '';

                        if Rec."Deal ID" <> '' then begin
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
                        end;
                        CurrPage.Update(false);
                    end;
                }
                field("Product Code"; Rec."Product Description")
                {
                    ApplicationArea = All;
                    Caption = 'Product';
                    ToolTip = 'Specifies the product from the related Deal.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DealLine: Record "NOVA Deal Line";
                        DealLineList: Page "NOVA Deal Line List"; // Reusing your new page 50128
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




                field("Supplier No."; Rec."Supplier No.") { }
                field("Supplier Name"; Rec."Supplier Name") { Editable = false; }
                // field("Item Description"; Rec."ItemDescription") { ApplicationArea = All; }
            }

            group(Pricing)
            {
                field("Unit Price"; Rec."Unit Price") { }
                field("Unit of Measure"; Rec."Unit of Measure") { }
                field(MOQ; Rec.MOQ) { }
            }

            group(Terms)
            {
                field("Validity Date"; Rec."Validity Date") { }
                field("Lead Time (Days)"; Rec."Lead Time (Days)") { }
                field(Incoterm; Rec.Incoterm)
                { }
                field("Payment Terms"; Rec."Payment Terms") { }
            }

            group(Additional)
            {
                field("Packaging Type"; Rec."Packaging Type") { }
                field(Notes; Rec.Notes) { MultiLine = true; }

                field("Received Date"; Rec."Received Date") { }
                field(Selected; Rec.Selected) { }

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
    actions
    {
        area(Processing)
        {

            action(SelectPricingSnapshot)
            {
                Caption = 'Next Page';
                ApplicationArea = All;
                Image = LinkAccount;


                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Snapshot: Record "NOVA Pricing Snapshot";
                    SnapshotPage: Page "NOVA Pricing Snapshot List"; //  LIST PAGE
                begin
                    //  Filter by Deal ID
                    Snapshot.Reset();
                    Snapshot.SetRange("Deal ID", Rec."Deal ID");

                    SnapshotPage.SetTableView(Snapshot);
                    SnapshotPage.LookupMode(true);

                    //  Open lookup
                    if SnapshotPage.RunModal() = Action::LookupOK then begin
                        SnapshotPage.GetRecord(Snapshot);

                        // Optional: store selection
                        // Rec.Validate("Snapshot No.", Snapshot."Snapshot No.");
                        // Rec.Modify(true);

                        Message(
                            'Snapshot %1 selected.',
                            Snapshot."Snapshot No."
                        );
                    end;
                end;
            }

            //     action(AIAutofill)
            //     {
            //         Caption = 'AI Autofill';
            //         ApplicationArea = All;
            //         Image = Process;
            //         Promoted = true;
            //         PromotedCategory = Process;

            //         trigger OnAction()
            //         var
            //             DocAttachment: Record "Document Attachment";
            //             DocType: Enum "NOVA Document Type";
            //         begin
            //             // 1. Reset filters and look ONLY for the "Autofill" type globally
            //             DocAttachment.Reset();
            //             DocAttachment.SetRange("NOVA Document Type", DocType::Autofill);

            //             if DocAttachment.FindFirst() then begin
            //                 // 2. Document found! Trigger the AI Process
            //                 Rec."AI Process" := true;
            //                 Rec.Modify(true);

            //                 Message('Found an "Autofill" document: %1. Processing started...', DocAttachment."File Name");
            //             end else begin
            //                 // 3. No document found - Alert the user
            //                 Error('No document with Type "Autofill" exists in the system. Please set a document type to "Autofill" before running this action.');
            //             end;
            //         end;
            //     }
        }

    }

}