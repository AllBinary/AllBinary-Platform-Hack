// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics;

class RealTimeStoreFrontStatistics extends \java\lang\Object_ implements \org\allbinary\business\context\modules\storefront\statistics\StoreFrontStatisticsInterface {
    public dynamic $storeFrontAdvertisementsStatisticsInterface = null;
    public dynamic $storeFrontUsersStatisticsInterface = null;
    public dynamic $storeFrontInventoryStatisticsInterface = null;
    public dynamic $storeFrontOrderHistoryStatisticsInterface = null;
    public static bool $jci_RealTimeStoreFrontStatistics = false;

    public static function jclinit(): void {
        if (self::$jci_RealTimeStoreFrontStatistics) {
            return;
        }
        self::$jci_RealTimeStoreFrontStatistics = true;
    }

    public function initFields_RealTimeStoreFrontStatistics(): this {
        return $this;
    }
    public function jinit_RealTimeStoreFrontStatistics_1(dynamic $storeFrontInterface): this {
        $this->jinit_Object_0();
        $this->initFields_RealTimeStoreFrontStatistics();
        $this->storeFrontAdvertisementsStatisticsInterface = (new \org\allbinary\business\context\modules\storefront\statistics\advertisements\StoreFrontAdvertisementsStatistics())->jinit_StoreFrontAdvertisementsStatistics_1($storeFrontInterface);
        $this->storeFrontUsersStatisticsInterface = (new \org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatistics())->jinit_StoreFrontUsersStatistics_1($storeFrontInterface);
        $this->storeFrontInventoryStatisticsInterface = (new \org\allbinary\business\context\modules\storefront\statistics\inventory\StoreFrontInventoryStatistics())->jinit_StoreFrontInventoryStatistics_1($storeFrontInterface);
        $this->storeFrontOrderHistoryStatisticsInterface = (new \org\allbinary\business\context\modules\storefront\statistics\orders\history\StoreFrontOrdersHistoryStatistics())->jinit_StoreFrontOrdersHistoryStatistics_1($storeFrontInterface);
        return $this;
    }
    public function getAdvertisements_0(): dynamic {
        return $this->storeFrontAdvertisementsStatisticsInterface;
    }
    public function getUsers_0(): dynamic {
        return $this->storeFrontUsersStatisticsInterface;
    }
    public function getInventory_0(): dynamic {
        return $this->storeFrontInventoryStatisticsInterface;
    }
    public function getOrders_0(): dynamic {
        return $this->storeFrontOrderHistoryStatisticsInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_RealTimeStoreFrontStatistics(): void {
    \org\allbinary\business\context\modules\storefront\statistics\RealTimeStoreFrontStatistics::jclinit();
}

