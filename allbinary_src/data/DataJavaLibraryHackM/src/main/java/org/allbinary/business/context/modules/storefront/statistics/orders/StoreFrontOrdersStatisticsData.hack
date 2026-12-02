// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\orders;

class StoreFrontOrdersStatisticsData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_StoreFrontOrdersStatisticsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontOrdersStatisticsData) {
            return;
        }
        self::$jci_StoreFrontOrdersStatisticsData = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefront\statistics\orders\StoreFrontOrdersStatisticsData())->jinit_StoreFrontOrdersStatisticsData_0();
    }

    public function initFields_StoreFrontOrdersStatisticsData(): this {
        $this->NAME = 'STOREFRONT_ORDERS_STATISTICS_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StoreFrontOrdersStatisticsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontOrdersStatisticsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontOrdersStatisticsData(): void {
    \org\allbinary\business\context\modules\storefront\statistics\orders\StoreFrontOrdersStatisticsData::jclinit();
}

