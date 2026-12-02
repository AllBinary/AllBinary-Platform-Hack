// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\observer;

class BasicMotionGesturesHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_BasicMotionGesturesHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_BasicMotionGesturesHandler) {
            return;
        }
        self::$jci_BasicMotionGesturesHandler = true;
        self::$SINGLETON = (new \org\allbinary\input\motion\gesture\observer\BasicMotionGesturesHandler())->jinit_BasicMotionGesturesHandler_0();
    }

    public function initFields_BasicMotionGesturesHandler(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_BasicMotionGesturesHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_BasicMotionGesturesHandler();
        return $this;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $baseMotionGestureEventListener = $eventListenerInterface;
        $baseMotionGestureEventListener->onMotionGestureEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicMotionGesturesHandler(): void {
    \org\allbinary\input\motion\gesture\observer\BasicMotionGesturesHandler::jclinit();
}

