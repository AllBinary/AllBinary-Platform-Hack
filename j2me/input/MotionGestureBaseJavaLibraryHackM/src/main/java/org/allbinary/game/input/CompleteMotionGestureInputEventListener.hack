// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class CompleteMotionGestureInputEventListener extends \java\lang\Object_ implements \org\allbinary\game\input\CompleteMotionGestureInputEventListenerInterface {
    public static bool $jci_CompleteMotionGestureInputEventListener = false;

    public static function jclinit(): void {
        if (self::$jci_CompleteMotionGestureInputEventListener) {
            return;
        }
        self::$jci_CompleteMotionGestureInputEventListener = true;
    }

    public function initFields_CompleteMotionGestureInputEventListener(): this {
        return $this;
    }

    public function jinit_CompleteMotionGestureInputEventListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CompleteMotionGestureInputEventListener();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
    }
    public function onCompleteMotionGestureInputEvent_1(dynamic $completeMotionGestureInputEvent): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_CompleteMotionGestureInputEventListener(): void {
    \org\allbinary\game\input\CompleteMotionGestureInputEventListener::jclinit();
}

