enum 50601 "NOVA Credit Status"
{
    Extensible = true;

    value(0; Blank)
    {
        Caption = 'Choose Credit Status';
    }

    value(1; Pending) { Caption = 'Pending'; }
    value(2; Approved) { Caption = 'Approved'; }
    value(3; Rejected) { Caption = 'Rejected'; }
    value(4; Override) { Caption = 'Override'; }
}