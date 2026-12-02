// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\inventory;

class StoreFrontInventoryStatisticsView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $storeFrontInventoryStatisticsInterface = null;
    public static bool $jci_StoreFrontInventoryStatisticsView = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontInventoryStatisticsView) {
            return;
        }
        self::$jci_StoreFrontInventoryStatisticsView = true;
    }

    public function initFields_StoreFrontInventoryStatisticsView(): this {
        return $this;
    }
    public function jinit_StoreFrontInventoryStatisticsView_1(dynamic $storeFrontInventoryStatisticsInterface): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontInventoryStatisticsView();
        $this->storeFrontInventoryStatisticsInterface = $storeFrontInventoryStatisticsInterface;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $hashMap = $this->storeFrontInventoryStatisticsInterface->toHashMap_0();
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\context\modules\storefront\statistics\inventory\StoreFrontInventoryStatisticsData::getInstance_0()->NAME, $hashMap);
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontInventoryStatisticsView(): void {
    \org\allbinary\business\context\modules\storefront\statistics\inventory\StoreFrontInventoryStatisticsView::jclinit();
}

