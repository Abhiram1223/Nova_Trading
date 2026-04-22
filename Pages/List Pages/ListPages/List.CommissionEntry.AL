page 50107 "NOVA Commission Entry List"
{
    PageType = List;
    SourceTable = "NOVA Commission Entry";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Commission Entries';
    CardPageId = "NOVA Commission Entry Card";
    SourceTableView =
        SORTING("Entry No.")
        ORDER(Descending);

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }

                field("Deal ID"; Rec."Deal ID")
                {
                    ApplicationArea = All;
                }

                field("Commission Base Amount"; Rec."Commission Base Amount")
                {
                    ApplicationArea = All;
                }

                field("NOVA Share %"; Rec."NOVA Share %")
                {
                    ApplicationArea = All;
                }

                field("Commission Amount"; Rec."Commission Amount")
                {
                    ApplicationArea = All;
                }

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }

                field("Commission Invoice No."; Rec."Commission Invoice No.")
                {
                    ApplicationArea = All;
                }

                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(NewEntry)
            {
                Caption = 'New Commission Entry';
                Image = New;

                trigger OnAction()
                var
                    CommRec: Record "NOVA Commission Entry";
                begin
                    CommRec.Init();
                    Page.Run(Page::"NOVA Commission Entry Card", CommRec);
                end;
            }
        }
    }
}




