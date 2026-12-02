// Generated Code Do Not Modify
namespace org\allbinary\input\motion;

class OnlyTouchButtonRecognizer extends \org\allbinary\input\motion\MotionRecognizer {
    public dynamic $touchButtonRecognizer = null;
    public bool $touchButtonProcessing = false;
    public static bool $jci_OnlyTouchButtonRecognizer = false;

    public static function jclinit(): void {
        if (self::$jci_OnlyTouchButtonRecognizer) {
            return;
        }
        self::$jci_OnlyTouchButtonRecognizer = true;
    }

    public function initFields_OnlyTouchButtonRecognizer(): this {
        $this->touchButtonProcessing = false;
        return $this;
    }
    public function jinit_OnlyTouchButtonRecognizer_0(): this {
        $this->jinit_MotionRecognizer_0();
        $this->initFields_OnlyTouchButtonRecognizer();
        $this->touchButtonRecognizer = (new \org\allbinary\input\motion\button\TouchButtonRecognizer())->jinit_TouchButtonRecognizer_0();
        return $this;
    }
    public function processStartMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        if ($this->touchButtonRecognizer->pressTouchButtonInput_3($x, $y, $deviceId)) {
            $this->touchButtonProcessing = true;
        }
    }
    public function processEndMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        if ($this->touchButtonProcessing) {
            $this->touchButtonProcessing = false;
        }
        if ($this->touchButtonRecognizer->releaseTouchButtonInput_3($x, $y, $deviceId)) {
            return;
        }
    }
    public function processDraggedMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        if ($this->touchButtonProcessing) {
            $this->touchButtonRecognizer->pressTouchButtonInput_3($x, $y, $deviceId);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OnlyTouchButtonRecognizer(): void {
    \org\allbinary\input\motion\OnlyTouchButtonRecognizer::jclinit();
}

