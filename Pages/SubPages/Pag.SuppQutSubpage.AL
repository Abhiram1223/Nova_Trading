page 50143 "NOVA Supplier Quote Subpage"
{
    PageType = ListPart;
    SourceTable = "NOVA Supplier Quote";
    ApplicationArea = All;
    AutoSplitKey = true;
    SourceTableView = sorting("Quote No.") order(descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Quote No"; Rec."Quote No.")
                {
                    ApplicationArea = All;
                    DrillDown = true;

                    trigger OnDrillDown()
                    var
                        Quote: Record "NOVA Supplier Quote";
                    begin
                        if Quote.Get(Rec."Quote No.") then
                            Page.Run(Page::"NOVA Supplier Quote Card", Quote);
                    end;
                }
                field("Supplier No."; Rec."Supplier No.") { }
                field("Supplier Name"; Rec."Supplier Name") { }
                field("Product Description"; Rec."Product Description") { }
                field("Unit Price"; Rec."Unit Price") { }
                field("Unit of Measure"; Rec."Unit of Measure") { }
                field("Validity Date"; Rec."Validity Date") { }
                field(Selected; Rec.Selected)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        // This 'true' parameter tells Business Central to save 
                        // the record and refresh all other parts on the page.
                        CurrPage.Update(true);
                    end;
                }


            }
        }
    }
}