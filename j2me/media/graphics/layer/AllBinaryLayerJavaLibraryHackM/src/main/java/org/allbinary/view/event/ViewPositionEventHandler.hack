// Generated Code Do Not Modify
namespace org\allbinary\view\event;

class ViewPositionEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_ViewPositionEventHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_ViewPositionEventHandler) {
            return;
        }
        self::$jci_ViewPositionEventHandler = true;
        self::$SINGLETON = (new \org\allbinary\view\event\ViewPositionEventHandler())->jinit_ViewPositionEventHandler_0();
    }

    public function initFields_ViewPositionEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_ViewPositionEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_ViewPositionEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $layerInterface): void {
        if ((!$this->list->contains_1($layerInterface))) {
            $this->list->add_1($layerInterface);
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
                $layerInterface = $this->list->objectArray->a[$index];
                $layerInterface->onChangeEvent_1($eventObject);
            } catch (\Throwable $jxN69702) {
                $jcN69702 = \JR::caught($jxN69702);
                if (($jcN69702 is \java\lang\Exception)) {
                    $e = $jcN69702;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN69702;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $viewPositionEventListenerInterface = ($eventListenerInterface);
        $viewPositionEventListenerInterface->onChangeEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewPositionEventHandler(): void {
    \org\allbinary\view\event\ViewPositionEventHandler::jclinit();
}

