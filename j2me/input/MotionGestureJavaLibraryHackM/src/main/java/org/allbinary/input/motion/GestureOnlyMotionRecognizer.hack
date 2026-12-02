// Generated Code Do Not Modify
namespace org\allbinary\input\motion;

class GestureOnlyMotionRecognizer extends \org\allbinary\input\motion\MotionRecognizer {
    public dynamic $motionGestureRecognizer = null;
    public int $id = 0;
    public static bool $jci_GestureOnlyMotionRecognizer = false;
    public static int $index = 0;
    public static dynamic $pointCircularPool = null;

    public static function jclinit(): void {
        if (self::$jci_GestureOnlyMotionRecognizer) {
            return;
        }
        self::$jci_GestureOnlyMotionRecognizer = true;
        self::$pointCircularPool = (new \org\allbinary\graphics\GPointCircularPool())->jinit_GPointCircularPool_1(40);
    }

    public function initFields_GestureOnlyMotionRecognizer(): this {
        return $this;
    }
    public function jinit_GestureOnlyMotionRecognizer_0(): this {
        $this->jinit_MotionRecognizer_0();
        $this->initFields_GestureOnlyMotionRecognizer();
        $this->id = (() ==> { $jt = self::$index; self::$index = \JR::i32($jt + 1); return $jt; })();
        $this->motionGestureRecognizer = (new \org\allbinary\input\motion\gesture\MotionGestureRecognizer())->jinit_MotionGestureRecognizer_1($this->id);
        return $this;
    }
    public function processStartMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        $point = self::$pointCircularPool->getNextInstance_0();
        $point->setX_1($x);
        $point->setY_1($y);
        $this->motionGestureRecognizer->processPressedMotionEvent_3($point, $deviceId, $modifiers);
    }
    public function processEndMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        $point = self::$pointCircularPool->getNextInstance_0();
        $point->setX_1($x);
        $point->setY_1($y);
        $this->motionGestureRecognizer->processReleasedMotionEvent_3($point, $deviceId, $modifiers);
    }
    public function processDraggedMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        $point = self::$pointCircularPool->getNextInstance_0();
        $point->setX_1($x);
        $point->setY_1($y);
        $this->motionGestureRecognizer->processDraggedMotionEvent_3($point, $deviceId, $modifiers);
    }
}

<<__DynamicallyCallable>>
function jclinit_GestureOnlyMotionRecognizer(): void {
    \org\allbinary\input\motion\GestureOnlyMotionRecognizer::jclinit();
}

