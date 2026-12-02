// Generated Code Do Not Modify
namespace org\allbinary\input\motion;

class AllMotionRecognizer extends \java\lang\Object_ {
    public int $id = 0;
    public static bool $jci_AllMotionRecognizer = false;
    public static int $index = 0;

    public static function jclinit(): void {
        if (self::$jci_AllMotionRecognizer) {
            return;
        }
        self::$jci_AllMotionRecognizer = true;
    }

    public function initFields_AllMotionRecognizer(): this {
        return $this;
    }
    public function jinit_AllMotionRecognizer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AllMotionRecognizer();
        $this->id = (() ==> { $jt = self::$index; self::$index = \JR::i32($jt + 1); return $jt; })();
        return $this;
    }
    public function processStartMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
    }
    public function processEndMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
    }
    public function processDraggedMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
    }
    public function processMovedMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
    }
    public function processScrolledMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
    }
    public function getId_0(): int {
        return $this->id;
    }
}

<<__DynamicallyCallable>>
function jclinit_AllMotionRecognizer(): void {
    \org\allbinary\input\motion\AllMotionRecognizer::jclinit();
}

