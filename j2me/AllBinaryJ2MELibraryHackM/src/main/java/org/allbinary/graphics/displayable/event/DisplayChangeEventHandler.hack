// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\event;

class DisplayChangeEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_DisplayChangeEventHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_DisplayChangeEventHandler) {
            return;
        }
        self::$jci_DisplayChangeEventHandler = true;
        self::$SINGLETON = (new \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler())->jinit_DisplayChangeEventHandler_0();
    }

    public function initFields_DisplayChangeEventHandler(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_DisplayChangeEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_DisplayChangeEventHandler();
        return $this;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $displayChangeEventListener = ($eventListenerInterface);
        $displayChangeEventListener->onDisplayChangeEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_DisplayChangeEventHandler(): void {
    \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::jclinit();
}

