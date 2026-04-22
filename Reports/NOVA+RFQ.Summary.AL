// report 50301 "NOVA Deal RFQ Summary"
// {
//     ApplicationArea = All;
//     Caption = 'Deal & RFQ Summary';
//     UsageCategory = ReportsAndAnalysis;
//     RDLCLayout = 'NOVA_Deal_RFQ_Summary.rdl';
//     DefaultLayout = RDLC;

//     // Caption = 'Deal & RFQ Summary';
//     // UsageCategory = ReportsAndAnalysis;
//     // ApplicationArea = All;
//     // DefaultLayout = Word;
//     // WordLayout = 'NOVA_Deal_RFQ_Summary.docx';   // ← You need to create this Word template

//     dataset
//     {
//         // RFQ Header Data
//         dataitem("NOVA RFQ Header"; "NOVA RFQ Header")
//         {
//             // RequestFilterFields = "Deal ID";
//             column(RFQ_No_; "RFQ No.") { }
//             column(RFQ_Description; "RFQ Description") { }
//             column(RFQ_Created_Date; "RFQ Created Date") { }
//             // column(RFQ_Created_Date_Text; RFQCreatedDateText) { }
//             column(RFQ_Status; Status) { }
//             column(RFQ_Due_Date; "RFQ Due Date") { }
//             //             trigger OnAfterGetRecord()
//             // begin
//             //     RFQCreatedDateText := Format("RFQ Created Date", 0, '<Day,2>-<Month,2>-<Year4>');
//             // end;

//             dataitem("NOVA Deal Header"; "NOVA Deal Header")
//             {
//                 DataItemLink = "Deal ID" = field("Deal ID");
//                 column(Deal_ID; "Deal ID") { }
//                 column(Deal_Type; "Deal Type") { }
//                 column(Sell_to_Customer_No_; "Sell-to Customer No.") { }
//                 column(Sell_to_Customer_Name; "Sell-to Customer Name") { }
//                 column(Currency_Code; "Currency Code") { }
//                 column(Status; Status) { }
//                 column(Incoterm; Incoterm) { }
//                 column(Destination_Port_City; "Destination Port/City") { }
//                 column(Total_Volume_KG; "Total Volume (KG)") { }
//                 column(Created_Date_Time; "Created Date/Time") { }
//                 dataitem("NOVA Deal Line"; "NOVA Deal Line")
//                 {
//                     DataItemLink = "Deal ID" = field("Deal ID");
//                     column(Line_No_; "Line No.") { }
//                     column(Item_No_; "Item No.") { }
//                     column(Item_Description; "Item Description") { }
//                     column(Quantity_KG; "Quantity (KG)") { }
//                     column(Selected_Supplier_No_; "Selected Supplier No.") { }
//                     column(Supplier_Name; "Supplier Name") { }
//                     column(Supplier_Unit_Cost; "Supplier Unit Cost") { }
//                     column(Calculated_Sales_Price; "Calculated Sales Price") { }
//                     column(Unit_of_Measure_Code; "Unit of Measure Code") { }
//                 }
//             }
//         }

//     }

//     // requestpage
//     // {
//     //     layout
//     //     {
//     //         area(content)
//     //         {
//     //             group(Options)
//     //             {
//     //                 field("Deal ID"; DealIDFilter)
//     //                 {
//     //                     ApplicationArea = All;
//     //                     Caption = 'Deal ID';
//     //                     TableRelation = "NOVA Deal Header"."Deal ID";
//     //                 }
//     //             }
//     //         }
//     //     }
//     // }
//     labels
//     {
//         Deal_ID_Lbl = 'Deal ID';
//         RFQ_No_Lbl = 'RFQ No.';
//         RFQ_Description_Lbl = 'RFQ Description';
//         RFQ_Created_Date_Lbl = 'RFQ Created Date';
//         RFQ_Status_Lbl = 'RFQ Status';
//         Item_No_Lbl = 'Item No.';
//         Item_Description_Lbl = 'Item Description';
//         Quantity_KG_Lbl = 'Quantity (KG)';
//         unitofMeasureCode_Lbl = 'Unit of Measure Code';

//     }

//     // var
//     //     DealIDFilter: Code[20];
// }
// // report 50301 "NOVA Deal RFQ Summary"
// // {
// //     DefaultLayout = Word;
// //     ApplicationArea = All;

// //     dataset
// //     {
// //         dataitem(Deal; "NOVA Deal Header")
// //         {
// //             column(Deal_ID; "Deal ID") { }


// //             dataitem(RFQ; "NOVA RFQ Header")
// //             {
// //                 DataItemLink = "Deal ID" = field("Deal ID");

// //                 column(RFQ_No_; "RFQ No.") { }
// //                 column(RFQ_Source; "RFQ Source") { }
// //                 column(RFQ_Description; "RFQ Description") { }
// //                 column(RFQ_Due_Date; "RFQ Due Date") { }
// //                 column(RFQ_Status; Status) { }


// //                 dataitem(DealLine; "NOVA Deal Line")
// //                 {
// //                     DataItemLink = "Deal ID" = field("Deal ID");

// //                     column(Item_No_; "Item No.") { }
// //                     column(Item_Description; "Item Description") { }
// //                     column(Quantity; "Quantity (KG)") { }
// //                     column(UOM; "Unit of Measure Code") { }
// //                     column(Supplier_No; "Selected Supplier No.") { }
// //                     column(Unit_Cost; "Supplier Unit Cost") { }
// //                     column(Logistics; "Logistics Cost") { }
// //                     column(Markup; "Markup %") { }
// //                     column(Sales_Price; "Calculated Sales Price") { }
// //                 }
// //             }
// //         }
// //     }
// // }
//above given is teh old working code
report 50301 "NOVA Deal RFQ Summary"
{
    ApplicationArea = All;
    Caption = 'Deal & RFQ Summary';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'NOVA_Deal_RFQ_Summary.rdl';
    DefaultLayout = RDLC;

    // Caption = 'Deal & RFQ Summary';
    // UsageCategory = ReportsAndAnalysis;
    // ApplicationArea = All;
    // DefaultLayout = Word;
    // WordLayout = 'NOVA_Deal_RFQ_Summary.docx';   // ← You need to create this Word template

    dataset
    {
        // RFQ Header Data
        dataitem("NOVA RFQ Header"; "NOVA RFQ Header")
        {
            // RequestFilterFields = "Deal ID";
            column(RFQ_No_; "RFQ No.") { }
            column(RFQ_Description; "RFQ Description") { }
            column(RFQ_Created_Date; "RFQ Created Date") { }
            column(RFQ_Status; Status) { }
            column(RFQ_Due_Date; "RFQ Due Date") { }
            dataitem("NOVA Deal Header"; "NOVA Deal Header")
            {
                DataItemLink = "Deal ID" = field("Deal ID");
                column(Deal_ID; "Deal ID") { }
                column(Deal_Type; "Deal Type") { }
                column(Sell_to_Customer_No_; "Sell-to Customer No.") { }
                column(Sell_to_Customer_Name; "Sell-to Customer Name") { }
                column(Currency_Code; "Currency Code") { }
                column(Status; Status) { }
                column(Incoterm; Incoterm) { }
                column(Destination_Port_City; "Destination Port/City") { }
                column(Total_Volume_KG; "Total Volume (KG)") { }
                column(Created_Date_Time; "Created Date/Time") { }
                dataitem("NOVA Deal Line"; "NOVA Deal Line")
                {
                    DataItemLink = "Deal ID" = field("Deal ID");
                    column(Line_No_; "Line No.") { }
                    column(Item_No_; "Item No.") { }
                    column(Item_Description; "Item Description") { }
                    column(Quantity_KG; "Quantity (KG)") { }
                    column(Selected_Supplier_No_; "Selected Supplier No.") { }
                    column(Supplier_Name; "Supplier Name") { }
                    column(Supplier_Unit_Cost; "Supplier Unit Cost") { }
                    column(Calculated_Sales_Price; "Calculated Sales Price") { }
                    column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                }
            }
        }

    }

    // requestpage
    // {
    //     layout
    //     {
    //         area(content)
    //         {
    //             group(Options)
    //             {
    //                 field("Deal ID"; DealIDFilter)
    //                 {
    //                     ApplicationArea = All;
    //                     Caption = 'Deal ID';
    //                     TableRelation = "NOVA Deal Header"."Deal ID";
    //                 }
    //             }
    //         }
    //     }
    // }
    labels
    {
        Deal_ID_Lbl = 'Deal ID';
        RFQ_No_Lbl = 'RFQ No.';
        RFQ_Description_Lbl = 'RFQ Description';
        RFQ_Created_Date_Lbl = 'RFQ Created Date';
        RFQ_Status_Lbl = 'RFQ Status';
        Item_No_Lbl = 'Item No.';
        Item_Description_Lbl = 'Item Description';
        Quantity_KG_Lbl = 'Quantity (KG)';
        unitofMeasureCode_Lbl = 'Unit of Measure Code';

    }

    // var
    //     DealIDFilter: Code[20];
}
// report 50301 "NOVA Deal RFQ Summary"
// {
//     DefaultLayout = Word;
//     ApplicationArea = All;

//     dataset
//     {
//         dataitem(Deal; "NOVA Deal Header")
//         {
//             column(Deal_ID; "Deal ID") { }


//             dataitem(RFQ; "NOVA RFQ Header")
//             {
//                 DataItemLink = "Deal ID" = field("Deal ID");

//                 column(RFQ_No_; "RFQ No.") { }
//                 column(RFQ_Source; "RFQ Source") { }
//                 column(RFQ_Description; "RFQ Description") { }
//                 column(RFQ_Due_Date; "RFQ Due Date") { }
//                 column(RFQ_Status; Status) { }


//                 dataitem(DealLine; "NOVA Deal Line")
//                 {
//                     DataItemLink = "Deal ID" = field("Deal ID");

//                     column(Item_No_; "Item No.") { }
//                     column(Item_Description; "Item Description") { }
//                     column(Quantity; "Quantity (KG)") { }
//                     column(UOM; "Unit of Measure Code") { }
//                     column(Supplier_No; "Selected Supplier No.") { }
//                     column(Unit_Cost; "Supplier Unit Cost") { }
//                     column(Logistics; "Logistics Cost") { }
//                     column(Markup; "Markup %") { }
//                     column(Sales_Price; "Calculated Sales Price") { }
//                 }
//             }
//         }
//     }
// }


