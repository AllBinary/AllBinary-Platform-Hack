// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\event;

class GeographicMapCellPositionEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_GeographicMapCellPositionEventHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellPositionEventHandler) {
            return;
        }
        self::$jci_GeographicMapCellPositionEventHandler = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\event\GeographicMapCellPositionEventHandler())->jinit_GeographicMapCellPositionEventHandler_0();
    }

    public function initFields_GeographicMapCellPositionEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GeographicMapCellPositionEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_GeographicMapCellPositionEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $miniMapLayer): void {
        if ((!$this->list->contains_1($miniMapLayer))) {
            $this->list->add_1($miniMapLayer);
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
                $miniMapLayer = $this->list->get_1($index);
                $miniMapLayer->onGeographicMapCellPositionEvent_1($eventObject);
            } catch (\Throwable $jxN70528) {
                $jcN70528 = \JR::caught($jxN70528);
                if (($jcN70528 is \java\lang\Exception)) {
                    $e = $jcN70528;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN70528;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function fireRemoveEvent_1(dynamic $eventObject): void {
        $list = $this->eventListenerInterfaceList;
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $miniMapLayer = $this->list->get_1($index);
                $miniMapLayer->onRemoveGeographicMapCellPositionEvent_1($eventObject);
            } catch (\Throwable $jxN70968) {
                $jcN70968 = \JR::caught($jxN70968);
                if (($jcN70968 is \java\lang\Exception)) {
                    $e = $jcN70968;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN70968;
                }
            }
        }
        $eventListenerInterface = \JR::nul();
        $geographicMapCellPositionEventListenerInterface = \JR::nul();
        $size = $list->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            try {
                $eventListenerInterface = $list->get_1($index);
                $geographicMapCellPositionEventListenerInterface = ($eventListenerInterface);
                $geographicMapCellPositionEventListenerInterface->onRemoveGeographicMapCellPositionEvent_1($eventObject);
            } catch (\Throwable $jxN71376) {
                $jcN71376 = \JR::caught($jxN71376);
                if (($jcN71376 is \java\lang\Exception)) {
                    $e = $jcN71376;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN71376;
                }
            }
        }
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $geographicMapCellPositionEventListenerInterface = ($eventListenerInterface);
        $geographicMapCellPositionEventListenerInterface->onGeographicMapCellPositionEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellPositionEventHandler(): void {
    \org\allbinary\media\graphics\geography\map\event\GeographicMapCellPositionEventHandler::jclinit();
}

