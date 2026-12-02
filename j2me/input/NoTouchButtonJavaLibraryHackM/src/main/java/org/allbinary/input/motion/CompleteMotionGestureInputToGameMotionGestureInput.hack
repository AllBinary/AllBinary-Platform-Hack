// Generated Code Do Not Modify
namespace org\allbinary\input\motion;

class CompleteMotionGestureInputToGameMotionGestureInput extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public static bool $jci_CompleteMotionGestureInputToGameMotionGestureInput = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CompleteMotionGestureInputToGameMotionGestureInput) {
            return;
        }
        self::$jci_CompleteMotionGestureInputToGameMotionGestureInput = true;
        self::$instance = (new \org\allbinary\input\motion\CompleteMotionGestureInputToGameMotionGestureInput())->jinit_CompleteMotionGestureInputToGameMotionGestureInput_0();
    }

    public function initFields_CompleteMotionGestureInputToGameMotionGestureInput(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_CompleteMotionGestureInputToGameMotionGestureInput_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CompleteMotionGestureInputToGameMotionGestureInput();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
        \org\allbinary\logic\communication\log\PreLogUtil::put_3('No Touch Button = No Compound Motion Gestures', $this, $this->commonStrings->INIT);
    }
}

<<__DynamicallyCallable>>
function jclinit_CompleteMotionGestureInputToGameMotionGestureInput(): void {
    \org\allbinary\input\motion\CompleteMotionGestureInputToGameMotionGestureInput::jclinit();
}

