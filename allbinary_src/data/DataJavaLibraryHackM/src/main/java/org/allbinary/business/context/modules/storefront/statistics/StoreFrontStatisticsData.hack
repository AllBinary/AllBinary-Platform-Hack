// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics;

class StoreFrontStatisticsData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_StoreFrontStatisticsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontStatisticsData) {
            return;
        }
        self::$jci_StoreFrontStatisticsData = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefront\statistics\StoreFrontStatisticsData())->jinit_StoreFrontStatisticsData_0();
    }

    public function initFields_StoreFrontStatisticsData(): this {
        $this->NAME = 'STOREFRONT_STATISTICS_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StoreFrontStatisticsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontStatisticsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontStatisticsData(): void {
    \org\allbinary\business\context\modules\storefront\statistics\StoreFrontStatisticsData::jclinit();
}

