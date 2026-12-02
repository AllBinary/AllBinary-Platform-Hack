// Generated Code Do Not Modify
namespace org\allbinary\game\tracking;

class TrackingEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $layerInterface = null;
    public static bool $jci_TrackingEvent = false;

    public static function jclinit(): void {
        if (self::$jci_TrackingEvent) {
            return;
        }
        self::$jci_TrackingEvent = true;
    }

    public function initFields_TrackingEvent(): this {
        $this->layerInterface = \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
        return $this;
    }
    public function jinit_TrackingEvent_1(dynamic $allBinaryLayerInterface): this {
        $this->jinit_AllBinaryEventObject_1($allBinaryLayerInterface);
        $this->initFields_TrackingEvent();
        if ((!\JR::same($allBinaryLayerInterface, \org\allbinary\game\tracking\TrackingEventHandler::getInstance_0()))) {
            $this->setLayerInterface_1($allBinaryLayerInterface);
        }
        return $this;
    }
    public function init_1(dynamic $anyType): void {
        $this->setSource_1($anyType);
    }
    public function getLayerInterface_0(): dynamic {
        return $this->layerInterface;
    }
    public function setLayerInterface_1(dynamic $layerInterface): void {
        $this->layerInterface = $layerInterface;
    }
    public function setLayerInterfaceForCircularStaticPool_1(dynamic $layerInterface): void {
        $this->layerInterface = $layerInterface;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("TrackingEvent: \n");
        $stringBuffer->append_1('LayerInterface: ');
        $stringBuffer->append_1($this->layerInterface->toString_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TrackingEvent(): void {
    \org\allbinary\game\tracking\TrackingEvent::jclinit();
}

