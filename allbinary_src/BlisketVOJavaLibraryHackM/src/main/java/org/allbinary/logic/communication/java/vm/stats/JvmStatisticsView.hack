// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\java\vm\stats;

class JvmStatisticsView extends \org\allbinary\logic\communication\java\vm\stats\JvmStatisticsMapping implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public static bool $jci_JvmStatisticsView = false;

    public static function jclinit(): void {
        if (self::$jci_JvmStatisticsView) {
            return;
        }
        self::$jci_JvmStatisticsView = true;
    }

    public function initFields_JvmStatisticsView(): this {
        return $this;
    }
    public function jinit_JvmStatisticsView_0(): this {
        $this->jinit_JvmStatisticsMapping_0();
        $this->initFields_JvmStatisticsView();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $hashMap = $this->toHashMap_0();
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$NAME, $hashMap);
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_JvmStatisticsView(): void {
    \org\allbinary\logic\communication\java\vm\stats\JvmStatisticsView::jclinit();
}

