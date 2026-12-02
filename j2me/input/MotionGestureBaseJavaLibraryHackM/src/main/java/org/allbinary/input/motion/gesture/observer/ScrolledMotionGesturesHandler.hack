// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\observer;

class ScrolledMotionGesturesHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_ScrolledMotionGesturesHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_ScrolledMotionGesturesHandler) {
            return;
        }
        self::$jci_ScrolledMotionGesturesHandler = true;
        self::$SINGLETON = (new \org\allbinary\input\motion\gesture\observer\ScrolledMotionGesturesHandler())->jinit_ScrolledMotionGesturesHandler_0();
    }

    public function initFields_ScrolledMotionGesturesHandler(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_ScrolledMotionGesturesHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_ScrolledMotionGesturesHandler();
        return $this;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $baseMotionGestureEventListener = $eventListenerInterface;
        $baseMotionGestureEventListener->onScrolledMotionGestureEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrolledMotionGesturesHandler(): void {
    \org\allbinary\input\motion\gesture\observer\ScrolledMotionGesturesHandler::jclinit();
}

