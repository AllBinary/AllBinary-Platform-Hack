// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\advertisements;

class StoreFrontAdvertisementsStatistics extends \java\lang\Object_ implements \org\allbinary\business\context\modules\storefront\statistics\advertisements\StoreFrontAdvertisementsStatisticsInterface {
    public static bool $jci_StoreFrontAdvertisementsStatistics = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontAdvertisementsStatistics) {
            return;
        }
        self::$jci_StoreFrontAdvertisementsStatistics = true;
    }

    public function initFields_StoreFrontAdvertisementsStatistics(): this {
        return $this;
    }
    public function jinit_StoreFrontAdvertisementsStatistics_1(dynamic $storeFrontInterface): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontAdvertisementsStatistics();
        return $this;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return $hashMap;
    }
    public function toVector_0(): dynamic {
        return null;
    }
    public function getKey_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontAdvertisementsStatistics(): void {
    \org\allbinary\business\context\modules\storefront\statistics\advertisements\StoreFrontAdvertisementsStatistics::jclinit();
}

