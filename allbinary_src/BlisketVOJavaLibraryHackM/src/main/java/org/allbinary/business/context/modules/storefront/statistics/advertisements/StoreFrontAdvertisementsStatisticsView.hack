// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\advertisements;

class StoreFrontAdvertisementsStatisticsView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $storeFrontAdvertisementsStatisticsInterface = null;
    public static bool $jci_StoreFrontAdvertisementsStatisticsView = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontAdvertisementsStatisticsView) {
            return;
        }
        self::$jci_StoreFrontAdvertisementsStatisticsView = true;
    }

    public function initFields_StoreFrontAdvertisementsStatisticsView(): this {
        return $this;
    }
    public function jinit_StoreFrontAdvertisementsStatisticsView_1(dynamic $storeFrontAdvertisementsStatisticsInterface): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontAdvertisementsStatisticsView();
        $this->storeFrontAdvertisementsStatisticsInterface = $storeFrontAdvertisementsStatisticsInterface;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $hashMap = $this->storeFrontAdvertisementsStatisticsInterface->toHashMap_0();
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\context\modules\storefront\statistics\advertisements\StoreFrontAdvertisementsStatisticsData::getInstance_0()->NAME, $hashMap);
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontAdvertisementsStatisticsView(): void {
    \org\allbinary\business\context\modules\storefront\statistics\advertisements\StoreFrontAdvertisementsStatisticsView::jclinit();
}

