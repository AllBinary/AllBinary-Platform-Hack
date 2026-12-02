// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics;

class RealTimeStoreFrontStatisticsView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $storeFrontStatisticsInterface = null;
    public dynamic $userRole = null;
    public static bool $jci_RealTimeStoreFrontStatisticsView = false;

    public static function jclinit(): void {
        if (self::$jci_RealTimeStoreFrontStatisticsView) {
            return;
        }
        self::$jci_RealTimeStoreFrontStatisticsView = true;
    }

    public function initFields_RealTimeStoreFrontStatisticsView(): this {
        return $this;
    }
    public function jinit_RealTimeStoreFrontStatisticsView_2(dynamic $storeFrontStatisticsInterface, dynamic $userRole): this {
        $this->jinit_Object_0();
        $this->initFields_RealTimeStoreFrontStatisticsView();
        $this->storeFrontStatisticsInterface = $storeFrontStatisticsInterface;
        $this->userRole = $userRole;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = $document->createElement_1(\org\allbinary\business\context\modules\storefront\statistics\StoreFrontStatisticsData::getInstance_0()->NAME);
        $storeFrontAdvertisementsStatisticsInterface = $this->storeFrontStatisticsInterface->getAdvertisements_0();
        $storeFrontAdvertisementsStatisticsDomNodeInterface = (new \org\allbinary\business\context\modules\storefront\statistics\advertisements\StoreFrontAdvertisementsStatisticsView())->jinit_StoreFrontAdvertisementsStatisticsView_1($storeFrontAdvertisementsStatisticsInterface);
        $node->appendChild_1($storeFrontAdvertisementsStatisticsDomNodeInterface->toXmlNode_1($document));
        $storeFrontInventoryStatisticsInterface = $this->storeFrontStatisticsInterface->getInventory_0();
        $storeFrontInventoryStatisticsDomNodeInterface = (new \org\allbinary\business\context\modules\storefront\statistics\inventory\StoreFrontInventoryStatisticsView())->jinit_StoreFrontInventoryStatisticsView_1($storeFrontInventoryStatisticsInterface);
        $node->appendChild_1($storeFrontInventoryStatisticsDomNodeInterface->toXmlNode_1($document));
        $storeFrontOrdersHistoryStatisticsInterface = $this->storeFrontStatisticsInterface->getOrders_0();
        $storeFrontOrdersHistoryStatisticsDomNodeInterface = (new \org\allbinary\business\context\modules\storefront\statistics\orders\history\StoreFrontOrdersHistoryStatisticsView())->jinit_StoreFrontOrdersHistoryStatisticsView_1($storeFrontOrdersHistoryStatisticsInterface);
        $node->appendChild_1($storeFrontOrdersHistoryStatisticsDomNodeInterface->toXmlNode_1($document));
        if ((\JR::same($this->userRole, \org\allbinary\business\user\role\UserRoleFactory::getInstance_0()->ADMINISTRATOR))) {
            $storeFrontUsersStatisticsInterface = $this->storeFrontStatisticsInterface->getUsers_0();
            $storeFrontUsersStatisticsDomNodeInterface = (new \org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatisticsView())->jinit_StoreFrontUsersStatisticsView_1($storeFrontUsersStatisticsInterface);
            $node->appendChild_1($storeFrontUsersStatisticsDomNodeInterface->toXmlNode_1($document));
        }
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_RealTimeStoreFrontStatisticsView(): void {
    \org\allbinary\business\context\modules\storefront\statistics\RealTimeStoreFrontStatisticsView::jclinit();
}

