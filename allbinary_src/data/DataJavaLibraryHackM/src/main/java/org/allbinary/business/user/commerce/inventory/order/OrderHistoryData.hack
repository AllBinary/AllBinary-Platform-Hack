// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\order;

class OrderHistoryData extends \java\lang\Object_ {
    public static bool $jci_OrderHistoryData = false;
    public static int $MAXIDLEN = 19;
    public static dynamic $DATEDELTA = 'DATE_DELTA';
    public static dynamic $DATETYPE = 'DATE_TYPE';
    public static dynamic $TYPELONG = 'TYPE_LONG';
    public static dynamic $TYPECAESAR = 'TYPE_CAESAR';
    public static dynamic $TODATE = 'TO_DATE';
    public static dynamic $FROMHOUR = 'FROM_HOUR';
    public static dynamic $FROMDAY = 'FROM_DAY';
    public static dynamic $FROMMONTH = 'FROM_MONTH';
    public static dynamic $FROMYEAR = 'FROM_YEAR';
    public static dynamic $TOHOUR = 'TO_HOUR';
    public static dynamic $TODAY = 'TO_DAY';
    public static dynamic $TOMONTH = 'TO_MONTH';
    public static dynamic $TOYEAR = 'TO_YEAR';
    public static dynamic $ORDERHISTORY = 'ORDERHISTORY';
    public static dynamic $SHIPPEDDATE = 'ORDERHISTORY_SHIPPED_DATE';
    public static dynamic $ORDERDATE = 'ORDERHISTORY_ORDER_DATE';
    public static dynamic $TRANSDATE = 'ORDERHISTORY_TRANS_DATE';
    public static dynamic $CANCELDATE = 'ORDERHISTORY_CANCEL_DATE';
    public static dynamic $SHIPPEDDATEFORMATTED = 'ORDERHISTORY_SHIPPED_DATE_FORMATTED';
    public static dynamic $ORDERDATEFORMATTED = 'ORDERHISTORY_ORDER_DATE_FORMATTED';
    public static dynamic $TRANSDATEFORMATTED = 'ORDERHISTORY_TRANS_DATE_FORMATTED';
    public static dynamic $CANCELDATEFORMATTED = 'ORDERHISTORY_CANCEL_DATE_FORMATTED';
    public static dynamic $SUBTOTAL = 'ORDERHISTORY_SUB_TOTAL';
    public static dynamic $SHIPPINGCOST = 'ORDERHISTORY_SHIPPING_COST';
    public static dynamic $TAX = 'ORDERHISTORY_TAX';
    public static dynamic $TOTAL = 'ORDERHISTORY_TOTAL';
    public static dynamic $CANCELINFO = 'ORDERHISTORY_CANCEL_INFO';
    public static dynamic $CANCELTYPE = 'ORDERHISTORY_CANCEL_TYPE';
    public static dynamic $STATUS = 'ORDERHISTORY_STATUS';
    public static dynamic $PREPROCESSINGNAME = 'PREPROCESSING';
    public static dynamic $PROCESSINGNAME = 'PROCESSING';
    public static dynamic $CANCELLEDNAME = 'CANCELLED';
    public static dynamic $PARTIALLYSHIPPEDNAME = 'PARTIALLYSHIPPED';
    public static dynamic $SHIPPEDNAME = 'SHIPPED';
    public static dynamic $PREPROCESSING = 'Order Preprocessing';
    public static dynamic $PROCESSING = 'Order Processing';
    public static dynamic $CANCELLED = 'Order Cancelled';
    public static dynamic $PARTIALLYSHIPPED = 'Order Partially Shipped';
    public static dynamic $SHIPPED = 'Order Shipped';
    public static dynamic $SETSTATUS = 'Set Status';

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryData) {
            return;
        }
        self::$jci_OrderHistoryData = true;
    }

    public function initFields_OrderHistoryData(): this {
        return $this;
    }

    public function jinit_OrderHistoryData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrderHistoryData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryData(): void {
    \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::jclinit();
}

