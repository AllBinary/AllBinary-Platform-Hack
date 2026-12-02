// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class PressGameKeyEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_PressGameKeyEventHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PressGameKeyEventHandler) {
            return;
        }
        self::$jci_PressGameKeyEventHandler = true;
        self::$instance = (new \org\allbinary\game\input\event\PressGameKeyEventHandler())->jinit_PressGameKeyEventHandler_0();
    }

    public function initFields_PressGameKeyEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_PressGameKeyEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_PressGameKeyEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $playerGameInput): void {
        if ((!$this->list->contains_1($playerGameInput))) {
            $this->list->add_1($playerGameInput);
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
                $playerGameInput = $this->list->objectArray->a[$index];
                $playerGameInput->onPressGameKeyEvent_1($eventObject);
            } catch (\Throwable $jxN68961) {
                $jcN68961 = \JR::caught($jxN68961);
                if (($jcN68961 is \java\lang\Exception)) {
                    $e = $jcN68961;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68961;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $pressGameKeyEventListenerInterface = ($eventListenerInterface);
        $pressGameKeyEventListenerInterface->onPressGameKeyEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_PressGameKeyEventHandler(): void {
    \org\allbinary\game\input\event\PressGameKeyEventHandler::jclinit();
}

