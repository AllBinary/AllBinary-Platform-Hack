// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\inventory;

class StoreFrontInventoryStatisticsData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $NUMBEROFITEMS = null;
    public dynamic $TOTALVALUE = null;
    public static bool $jci_StoreFrontInventoryStatisticsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontInventoryStatisticsData) {
            return;
        }
        self::$jci_StoreFrontInventoryStatisticsData = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefront\statistics\inventory\StoreFrontInventoryStatisticsData())->jinit_StoreFrontInventoryStatisticsData_0();
    }

    public function initFields_StoreFrontInventoryStatisticsData(): this {
        $this->NAME = 'STOREFRONT_INVENTORY_STATISTICS_NAME';
        $this->NUMBEROFITEMS = 'STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS';
        $this->TOTALVALUE = 'STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StoreFrontInventoryStatisticsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontInventoryStatisticsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontInventoryStatisticsData(): void {
    \org\allbinary\business\context\modules\storefront\statistics\inventory\StoreFrontInventoryStatisticsData::jclinit();
}

