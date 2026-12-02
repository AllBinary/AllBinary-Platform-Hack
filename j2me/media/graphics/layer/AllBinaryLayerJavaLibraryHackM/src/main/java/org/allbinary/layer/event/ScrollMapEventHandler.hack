// Generated Code Do Not Modify
namespace org\allbinary\layer\event;

class ScrollMapEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_ScrollMapEventHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_ScrollMapEventHandler) {
            return;
        }
        self::$jci_ScrollMapEventHandler = true;
        self::$SINGLETON = (new \org\allbinary\layer\event\ScrollMapEventHandler())->jinit_ScrollMapEventHandler_0();
    }

    public function initFields_ScrollMapEventHandler(): this {
        return $this;
    }
    public function jinit_ScrollMapEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_ScrollMapEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $scrollMapEventListenerInterface = ($eventListenerInterface);
        $scrollMapEventListenerInterface->onMoveEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollMapEventHandler(): void {
    \org\allbinary\layer\event\ScrollMapEventHandler::jclinit();
}

