// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\advertisements;

class StoreFrontAdvertisementsStatisticsData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_StoreFrontAdvertisementsStatisticsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontAdvertisementsStatisticsData) {
            return;
        }
        self::$jci_StoreFrontAdvertisementsStatisticsData = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefront\statistics\advertisements\StoreFrontAdvertisementsStatisticsData())->jinit_StoreFrontAdvertisementsStatisticsData_0();
    }

    public function initFields_StoreFrontAdvertisementsStatisticsData(): this {
        $this->NAME = 'STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StoreFrontAdvertisementsStatisticsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontAdvertisementsStatisticsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontAdvertisementsStatisticsData(): void {
    \org\allbinary\business\context\modules\storefront\statistics\advertisements\StoreFrontAdvertisementsStatisticsData::jclinit();
}

