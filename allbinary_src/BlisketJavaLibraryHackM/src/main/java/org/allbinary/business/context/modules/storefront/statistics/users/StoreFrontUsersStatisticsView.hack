// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\users;

class StoreFrontUsersStatisticsView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $storeFrontUsersStatisticsInterface = null;
    public static bool $jci_StoreFrontUsersStatisticsView = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontUsersStatisticsView) {
            return;
        }
        self::$jci_StoreFrontUsersStatisticsView = true;
    }

    public function initFields_StoreFrontUsersStatisticsView(): this {
        return $this;
    }
    public function jinit_StoreFrontUsersStatisticsView_1(dynamic $storeFrontUsersStatisticsInterface): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontUsersStatisticsView();
        $this->storeFrontUsersStatisticsInterface = $storeFrontUsersStatisticsInterface;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $hashMap = $this->storeFrontUsersStatisticsInterface->toHashMap_0();
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatisticsData::getInstance_0()->NAME, $hashMap);
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontUsersStatisticsView(): void {
    \org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatisticsView::jclinit();
}

