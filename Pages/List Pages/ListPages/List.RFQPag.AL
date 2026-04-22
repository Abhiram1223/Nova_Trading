page 50102 "NOVA RFQ List"
{
    PageType = List;
    SourceTable = "NOVA RFQ Header";
    Caption = 'RFQ';
    ApplicationArea = All;
    CardPageId = "NOVA RFQ Card";
    UsageCategory = Lists;

    SourceTableView = sorting("RFQ No.") order(descending);
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("RFQ No."; Rec."RFQ No.")
                {
                    ApplicationArea = All;
                }
                field("RFQ Source"; Rec."RFQ Source")
                {
                    ApplicationArea = All;
                }
                field("Deal ID"; Rec."Deal ID")
                {
                    ApplicationArea = All;

                }
                field("RFQ Description"; Rec."RFQ Description")
                {
                    ApplicationArea = All;
                }
                field("RFQ Created Date"; Rec."RFQ Created Date")
                {
                    ApplicationArea = All;
                }
                field("RFQ Created By"; Rec."RFQ Created By")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                // field("Supplier Count"; Rec."Supplier Count")
                // {
                //     ApplicationArea = All;
                // }
                field("RFQ Due Date"; Rec."RFQ Due Date")
                {
                    ApplicationArea = All;
                }
                field("Selected Supplier No."; Rec."Selected Supplier No.")
                {
                    ApplicationArea = All;
                }
                field("Closed Date"; Rec."Closed Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            action(OpenDealList)
            {
                Caption = 'Deal View';
                Image = List;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Page.Run(Page::"NOVA Deal List");
                end;
            }
        }
    }


}