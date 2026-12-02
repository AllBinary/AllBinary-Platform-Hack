// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\observer;

class MovedMotionGesturesHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_MovedMotionGesturesHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_MovedMotionGesturesHandler) {
            return;
        }
        self::$jci_MovedMotionGesturesHandler = true;
        self::$SINGLETON = (new \org\allbinary\input\motion\gesture\observer\MovedMotionGesturesHandler())->jinit_MovedMotionGesturesHandler_0();
    }

    public function initFields_MovedMotionGesturesHandler(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_MovedMotionGesturesHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_MovedMotionGesturesHandler();
        return $this;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $baseMotionGestureEventListener = $eventListenerInterface;
        $baseMotionGestureEventListener->onMotionGestureEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_MovedMotionGesturesHandler(): void {
    \org\allbinary\input\motion\gesture\observer\MovedMotionGesturesHandler::jclinit();
}

