// Generated Code Do Not Modify
namespace org\allbinary\input\event;

class VirtualKeyboardEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $SHOW_EVENT = null;
    public dynamic $HIDE_EVENT = null;
    public static bool $jci_VirtualKeyboardEventHandler = false;
    public static dynamic $gameKeyEventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_VirtualKeyboardEventHandler) {
            return;
        }
        self::$jci_VirtualKeyboardEventHandler = true;
        self::$gameKeyEventHandler = (new \org\allbinary\input\event\VirtualKeyboardEventHandler())->jinit_VirtualKeyboardEventHandler_0();
    }

    public function initFields_VirtualKeyboardEventHandler(): this {
        $this->SHOW_EVENT = (new \org\allbinary\input\event\VirtualKeyboardEvent())->jinit_VirtualKeyboardEvent_1(\org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE);
        $this->HIDE_EVENT = (new \org\allbinary\input\event\VirtualKeyboardEvent())->jinit_VirtualKeyboardEvent_1(\org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE);
        return $this;
    }
    public function jinit_VirtualKeyboardEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_VirtualKeyboardEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$gameKeyEventHandler;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $virtualKeyboardEventListenerInterface = $eventListenerInterface;
        $virtualKeyboardEventListenerInterface->onVirtualKeyboardEvent_1($eventObject);
    }
    public function open_0(): void {
        try {
            \java\lang\Thread::sleep_1(120);
            $this->fireEvent_1($this->SHOW_EVENT);
        } catch (\Throwable $jxN69230) {
            $jcN69230 = \JR::caught($jxN69230);
            if (($jcN69230 is \java\lang\Exception)) {
                $e = $jcN69230;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'open', $e);
            } else {
                throw $jxN69230;
            }
        }
    }
    public function close_0(): void {
        try {
            \java\lang\Thread::sleep_1(120);
            $this->fireEvent_1($this->HIDE_EVENT);
        } catch (\Throwable $jxN69414) {
            $jcN69414 = \JR::caught($jxN69414);
            if (($jcN69414 is \java\lang\Exception)) {
                $e = $jcN69414;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CLOSE, $e);
            } else {
                throw $jxN69414;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_VirtualKeyboardEventHandler(): void {
    \org\allbinary\input\event\VirtualKeyboardEventHandler::jclinit();
}

