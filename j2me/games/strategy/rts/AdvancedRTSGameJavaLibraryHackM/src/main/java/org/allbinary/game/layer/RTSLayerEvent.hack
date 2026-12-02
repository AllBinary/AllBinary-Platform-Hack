// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class RTSLayerEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $rtsLayer = null;
    public static bool $jci_RTSLayerEvent = false;

    public static function jclinit(): void {
        if (self::$jci_RTSLayerEvent) {
            return;
        }
        self::$jci_RTSLayerEvent = true;
    }

    public function initFields_RTSLayerEvent(): this {
        $this->rtsLayer = \org\allbinary\game\layer\NullPathFindingLayer::$NULL_PATH_FINDING_LAYER;
        return $this;
    }
    public function jinit_RTSLayerEvent_1(dynamic $rtsLayer): this {
        $this->jinit_AllBinaryEventObject_1($rtsLayer);
        $this->initFields_RTSLayerEvent();
        return $this;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("RTSLayerEvent: \n");
        $stringBuffer->append_1('RTSLayer: ');
        $stringBuffer->append_1($this->getRtsLayer_0()->toString_0());
        return $stringBuffer->toString_0();
    }
    public function getRtsLayer_0(): dynamic {
        return $this->rtsLayer;
    }
    public function setRtsLayer_1(dynamic $rtsLayer): void {
        $this->rtsLayer = $rtsLayer;
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayerEvent(): void {
    \org\allbinary\game\layer\RTSLayerEvent::jclinit();
}

