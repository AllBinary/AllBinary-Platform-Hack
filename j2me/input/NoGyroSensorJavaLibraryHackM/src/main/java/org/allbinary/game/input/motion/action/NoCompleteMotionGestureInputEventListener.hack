// Generated Code Do Not Modify
namespace org\allbinary\game\input\motion\action;

class NoCompleteMotionGestureInputEventListener extends \java\lang\Object_ implements \org\allbinary\game\input\CompleteMotionGestureInputEventListenerInterface {
    public static bool $jci_NoCompleteMotionGestureInputEventListener = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoCompleteMotionGestureInputEventListener) {
            return;
        }
        self::$jci_NoCompleteMotionGestureInputEventListener = true;
        self::$instance = (new \org\allbinary\game\input\motion\action\NoCompleteMotionGestureInputEventListener())->jinit_NoCompleteMotionGestureInputEventListener_0();
    }

    public function initFields_NoCompleteMotionGestureInputEventListener(): this {
        return $this;
    }
    public function jinit_NoCompleteMotionGestureInputEventListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoCompleteMotionGestureInputEventListener();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onCompleteMotionGestureInputEvent_1(dynamic $completeMotionGestureInputEvent): void {
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoCompleteMotionGestureInputEventListener(): void {
    \org\allbinary\game\input\motion\action\NoCompleteMotionGestureInputEventListener::jclinit();
}

