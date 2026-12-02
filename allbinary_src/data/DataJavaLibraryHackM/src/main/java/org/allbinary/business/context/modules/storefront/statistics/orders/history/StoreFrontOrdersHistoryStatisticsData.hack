// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\orders\history;

class StoreFrontOrdersHistoryStatisticsData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $NUMBEROFORDERS = null;
    public dynamic $SUBTOTAL = null;
    public dynamic $SHIPPINGCOST = null;
    public dynamic $TAXES = null;
    public dynamic $TOTAL = null;
    public static bool $jci_StoreFrontOrdersHistoryStatisticsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontOrdersHistoryStatisticsData) {
            return;
        }
        self::$jci_StoreFrontOrdersHistoryStatisticsData = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefront\statistics\orders\history\StoreFrontOrdersHistoryStatisticsData())->jinit_StoreFrontOrdersHistoryStatisticsData_0();
    }

    public function initFields_StoreFrontOrdersHistoryStatisticsData(): this {
        $this->NAME = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME';
        $this->NUMBEROFORDERS = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS';
        $this->SUBTOTAL = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL';
        $this->SHIPPINGCOST = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST';
        $this->TAXES = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES';
        $this->TOTAL = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StoreFrontOrdersHistoryStatisticsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontOrdersHistoryStatisticsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontOrdersHistoryStatisticsData(): void {
    \org\allbinary\business\context\modules\storefront\statistics\orders\history\StoreFrontOrdersHistoryStatisticsData::jclinit();
}

