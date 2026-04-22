enum 50602 "NOVA Deal Status"
{
    Extensible = true;

    value(0; ChooseStatus)
    {
        Caption = 'Choose Status';
    }

    value(1; Draft) { Caption = 'Draft'; }
    value(2; Pricing) { Caption = 'Pricing'; }
    value(3; PendingApproval) { Caption = 'Pending Approval'; }
    value(4; Approved) { Caption = 'Approved'; }
    value(5; Confirmed) { Caption = 'Confirmed'; }
    value(6; InExecution) { Caption = 'In Execution'; }
    value(7; Shipped) { Caption = 'Shipped'; }
    value(8; Invoiced) { Caption = 'Invoiced'; }
    value(9; Closed) { Caption = 'Successfully Closed'; }
    value(10; Lost) { Caption = 'Lost/Rejected'; }
}