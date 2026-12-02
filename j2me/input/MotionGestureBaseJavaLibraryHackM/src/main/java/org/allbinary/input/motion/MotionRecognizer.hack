// Generated Code Do Not Modify
namespace org\allbinary\input\motion;

class MotionRecognizer extends \java\lang\Object_ {
    public static bool $jci_MotionRecognizer = false;

    public static function jclinit(): void {
        if (self::$jci_MotionRecognizer) {
            return;
        }
        self::$jci_MotionRecognizer = true;
    }

    public function initFields_MotionRecognizer(): this {
        return $this;
    }

    public function jinit_MotionRecognizer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MotionRecognizer();
        return $this;
    }
    public function processStartMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
    }
    public function processEndMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
    }
    public function processDraggedMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionRecognizer(): void {
    \org\allbinary\input\motion\MotionRecognizer::jclinit();
}

