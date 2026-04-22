page 50105 "NOVA Pricing Snapshot List"
{
    PageType = List;
    SourceTable = "NOVA Pricing Snapshot";
    Caption = 'Pricing Snapshot';
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "NOVA Pricing Snapshot Card";
    SourceTableView = sorting("Snapshot No.") order(descending);
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Snapshot No."; Rec."Snapshot No.")
                {
                    Caption = 'Snapshot No.';
                }
                field("Deal ID"; Rec."Deal ID")
                {
                    Caption = 'Deal ID';
                }
                field("Snapshot Date/Time"; Rec."Snapshot Date")
                {
                    Caption = 'Snapshot Date';
                }
                field("Supplier Unit Cost"; Rec."Supplier Unit Cost")
                {
                    Caption = 'Supplier Unit Cost';
                }
                field("Total Logistics Cost"; Rec."Total Logistics Cost")
                {
                    Caption = 'Total Logistics Cost';
                }
                field("Customer Sales Price"; Rec."Customer Sales Price")
                {
                    Caption = 'Customer Sales Price';
                }
                field("Margin %"; Rec."Margin %")
                {
                    Caption = 'Margin %';
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    Caption = 'Approval Status';
                }
            }
        }
    }
}