// Generated Code Do Not Modify
namespace org\allbinary\game\combat\destroy\event;

class DestroyedEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $allBinaryGameCanvas = null;
    public dynamic $allBinaryLayerInterface = null;
    public static bool $jci_DestroyedEvent = false;

    public static function jclinit(): void {
        if (self::$jci_DestroyedEvent) {
            return;
        }
        self::$jci_DestroyedEvent = true;
    }

    public function initFields_DestroyedEvent(): this {
        $this->allBinaryGameCanvas = \org\allbinary\game\displayable\canvas\NullGameCanvas::getInstance_0();
        $this->allBinaryLayerInterface = \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
        return $this;
    }
    public function jinit_DestroyedEvent_1(dynamic $combatGameCanvas): this {
        $this->jinit_AllBinaryEventObject_1(\org\allbinary\game\combat\destroy\event\DestroyedEventHandler::getInstance_0());
        $this->initFields_DestroyedEvent();
        $this->setAllBinaryGameCanvas_1($combatGameCanvas);
        return $this;
    }
    public function getAllBinaryGameCanvas_0(): dynamic {
        return $this->allBinaryGameCanvas;
    }
    public function getLayerInterface_0(): dynamic {
        return $this->allBinaryLayerInterface;
    }
    public function setAllBinaryGameCanvas_1(dynamic $allBinaryGameCanvas): void {
        $this->allBinaryGameCanvas = $allBinaryGameCanvas;
    }
    public function setLayerInterfaceForCircularStaticPool_1(dynamic $allBinaryLayerInterface): void {
        $this->allBinaryLayerInterface = $allBinaryLayerInterface;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("DestroyedEvent: \n");
        $stringBuffer->append_1('AllBinaryLayerInterface: ');
        $stringBuffer->append_1($this->allBinaryLayerInterface->toString_0());
        $stringBuffer->append_1("\nAllBinaryGameCanvas: ");
        $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($this->getAllBinaryGameCanvas_0()));
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DestroyedEvent(): void {
    \org\allbinary\game\combat\destroy\event\DestroyedEvent::jclinit();
}

