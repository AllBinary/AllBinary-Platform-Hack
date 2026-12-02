// Generated Code Do Not Modify
namespace org\allbinary\layer\event;

class LayerManagerEventListener extends \java\lang\Object_ implements \org\allbinary\layer\event\LayerManagerEventListenerInterface {
    public static bool $jci_LayerManagerEventListener = false;

    public static function jclinit(): void {
        if (self::$jci_LayerManagerEventListener) {
            return;
        }
        self::$jci_LayerManagerEventListener = true;
    }

    public function initFields_LayerManagerEventListener(): this {
        return $this;
    }

    public function jinit_LayerManagerEventListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LayerManagerEventListener();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
    }
    public function onCreateLayerManagerEvent_1(dynamic $layerManagerEvent): void {
    }
    public function onDeleteLayerManagerEvent_1(dynamic $layerManagerEvent): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerManagerEventListener(): void {
    \org\allbinary\layer\event\LayerManagerEventListener::jclinit();
}

