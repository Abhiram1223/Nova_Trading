page 50142 "NOVA Deal Line Subpage"
{
    PageType = ListPart;
    SourceTable = "NOVA Deal Line";
    ApplicationArea = All;
    Caption = 'Product Line';
    SourceTableView = sorting("Deal ID") order(descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Deal ID"; Rec."Deal ID")
                {
                    Editable = false;
                }

                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }

                field("Item No."; Rec."Item No.")
                {
                    ShowMandatory = true;
                    trigger OnValidate()
                    var
                        ItemRec: Record Item;
                    begin
                        if Rec."Item No." = '' then begin
                            Rec."Item Description" := '';
                            exit;
                        end;

                        if ItemRec.Get(Rec."Item No.") then begin
                            Rec."Item Description" := ItemRec.Description;
                            Rec."Unit of Measure Code" := ItemRec."Base Unit of Measure";
                        end;

                        CurrPage.Update(); //  refresh UI
                    end;


                }

                field(Description; Rec."Item Description") { Editable = false; }

                field("Quantity (KG)"; Rec."Quantity (KG)")
                {
                    ShowMandatory = true;
                }

                field("Unit of Measure Code"; Rec."Unit of Measure Code") { }

                field("Selected Supplier No."; Rec."Selected Supplier No.")
                {
                    ShowMandatory = true;
                    Visible = NOT IsRFQMode;

                }
                field("Selected Supplier Name"; Rec."Supplier Name")
                {
                    ShowMandatory = true;
                    Visible = NOT IsRFQMode;

                }
                field("Quote No."; Rec."Quote No.")
                {
                    ApplicationArea = All;
                }


                // field("Supplier Unit Cost"; Rec."Supplier Unit Cost")
                // {
                //     ShowMandatory = true;
                //     Visible = NOT IsRFQMode;
                // }


                //     field("Logistics Cost"; Rec."Logistics Cost")
                //     {
                //         ShowMandatory = true;
                //         Visible = NOT IsRFQMode;
                //     }

                //     field("Markup %"; Rec."Markup %")
                //     {
                //         ShowMandatory = true;
                //         Visible = NOT IsRFQMode;
                //     }

                //     field("Calculated Sales Price"; Rec."Calculated Sales Price") { Visible = NOT IsRFQMode; }

                //     field("Batch/Lot No."; Rec."Batch/Lot No.") { Visible = NOT IsRFQMode; }

                //     field("COA Received"; Rec."COA Received") { Visible = NOT IsRFQMode; }
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    var
        DealLine: Record "NOVA Deal Line";
    begin

        if Rec."Line No." = 0 then begin

            DealLine.Reset();
            DealLine.SetRange("Deal ID", Rec."Deal ID");

            if DealLine.FindLast() then
                Rec."Line No." := DealLine."Line No." + 1
            else
                Rec."Line No." := 1;

        end;


    end;
    // Code to not add any deal lines after deal status ="confirmed"


    //To hide specific fields on a subpage when it is used inside a particular parent page (like your RFQ Card),
    var
        IsRFQMode: Boolean;
        IsConfirmed: Boolean;

    // Create a procedure that the parent page can call
    procedure SetRFQMode(NewMode: Boolean)
    begin
        IsRFQMode := NewMode;
    end;

}