// Generated Code Do Not Modify
namespace org\allbinary\bounds\event;

class BoundsChangeEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_BoundsChangeEventHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_BoundsChangeEventHandler) {
            return;
        }
        self::$jci_BoundsChangeEventHandler = true;
        self::$SINGLETON = (new \org\allbinary\bounds\event\BoundsChangeEventHandler())->jinit_BoundsChangeEventHandler_0();
    }

    public function initFields_BoundsChangeEventHandler(): this {
        return $this;
    }
    public function jinit_BoundsChangeEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_BoundsChangeEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $boundsChangeEventListener = $eventListenerInterface;
        $boundsChangeEventListener->onBoundsChangeEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_BoundsChangeEventHandler(): void {
    \org\allbinary\bounds\event\BoundsChangeEventHandler::jclinit();
}

