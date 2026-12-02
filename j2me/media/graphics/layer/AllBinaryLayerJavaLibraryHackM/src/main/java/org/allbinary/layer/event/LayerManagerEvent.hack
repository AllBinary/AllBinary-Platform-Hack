// Generated Code Do Not Modify
namespace org\allbinary\layer\event;

class LayerManagerEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $layerInterface = null;
    public dynamic $crud = null;
    public static bool $jci_LayerManagerEvent = false;

    public static function jclinit(): void {
        if (self::$jci_LayerManagerEvent) {
            return;
        }
        self::$jci_LayerManagerEvent = true;
    }

    public function initFields_LayerManagerEvent(): this {
        $this->layerInterface = \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
        return $this;
    }
    public function jinit_LayerManagerEvent_2(dynamic $layerManager, dynamic $crud): this {
        $this->jinit_AllBinaryEventObject_1($layerManager);
        $this->initFields_LayerManagerEvent();
        $this->crud = $crud;
        return $this;
    }
    public function getLayerInterface_0(): dynamic {
        return $this->layerInterface;
    }
    public function setLayerInterface_1(dynamic $layerInterface): void {
        $this->layerInterface = $layerInterface;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("LayerManagerEvent: \n");
        $stringBuffer->append_1('LayerInterface: ');
        $stringBuffer->append_1($this->getLayerInterface_0()->toString_0());
        $stringBuffer->append_1("\nCRUD: ");
        $stringBuffer->append_1($this->crud);
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerManagerEvent(): void {
    \org\allbinary\layer\event\LayerManagerEvent::jclinit();
}

