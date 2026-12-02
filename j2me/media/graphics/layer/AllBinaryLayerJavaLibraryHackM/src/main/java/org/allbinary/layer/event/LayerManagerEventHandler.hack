// Generated Code Do Not Modify
namespace org\allbinary\layer\event;

class LayerManagerEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public dynamic $CREATE = null;
    public dynamic $DELETE = null;
    public static bool $jci_LayerManagerEventHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LayerManagerEventHandler) {
            return;
        }
        self::$jci_LayerManagerEventHandler = true;
        self::$instance = (new \org\allbinary\layer\event\LayerManagerEventHandler())->jinit_LayerManagerEventHandler_0();
    }

    public function initFields_LayerManagerEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->CREATE = 'Create';
        $this->DELETE = 'Delete';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LayerManagerEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_LayerManagerEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $layerManagerEventListener): void {
        if ((!$this->list->contains_1($layerManagerEventListener))) {
            $this->list->add_1($layerManagerEventListener);
        }
    }
    public function removeAllListeners_0(): void {
        $this->list->clear_0();
        parent::removeAllListeners_0();
    }
    public function removeListener_1(dynamic $eventListenerInterface): void {
        $this->list->remove_1($eventListenerInterface);
        parent::removeListener_1($eventListenerInterface);
    }
    public function fireEvent_1(dynamic $eventObject): void {
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $layerManagerEventListener = $this->list->objectArray->a[$index];
                $layerManagerEventListener->onCreateLayerManagerEvent_1($eventObject);
            } catch (\Throwable $jxN68394) {
                $jcN68394 = \JR::caught($jxN68394);
                if (($jcN68394 is \java\lang\Exception)) {
                    $e = $jcN68394;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68394;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function fireDeleteEvent_1(dynamic $eventObject): void {
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $layerManagerEventListener = $this->list->objectArray->a[$index];
                $layerManagerEventListener->onDeleteLayerManagerEvent_1($eventObject);
            } catch (\Throwable $jxN68887) {
                $jcN68887 = \JR::caught($jxN68887);
                if (($jcN68887 is \java\lang\Exception)) {
                    $e = $jcN68887;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68887;
                }
            }
        }
        $eventListenerInterfaceList = $this->eventListenerInterfaceList;
        $eventListenerInterface = \JR::nul();
        $layerManagerEventListenerInterface = \JR::nul();
        $listenerIndex = 0;
        while (($listenerIndex < $eventListenerInterfaceList->size_0())) {
            try {
                $eventListenerInterface = $eventListenerInterfaceList->objectArray->a[$listenerIndex];
                $layerManagerEventListenerInterface = ($eventListenerInterface);
                $layerManagerEventListenerInterface->onDeleteLayerManagerEvent_1($eventObject);
            } catch (\Throwable $jxN69329) {
                $jcN69329 = \JR::caught($jxN69329);
                if (($jcN69329 is \java\lang\Exception)) {
                    $e = $jcN69329;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN69329;
                }
            }
            $listenerIndex = \JR::i32($listenerIndex + 1);
        }
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $layerManagerEventListenerInterface = ($eventListenerInterface);
        $layerManagerEventListenerInterface->onCreateLayerManagerEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerManagerEventHandler(): void {
    \org\allbinary\layer\event\LayerManagerEventHandler::jclinit();
}

