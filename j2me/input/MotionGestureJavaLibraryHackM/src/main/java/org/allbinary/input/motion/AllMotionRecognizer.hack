// Generated Code Do Not Modify
namespace org\allbinary\input\motion;

class AllMotionRecognizer extends \org\allbinary\input\motion\MotionRecognizer {
    public dynamic $logUtil = null;
    public dynamic $motionGestureRecognizer = null;
    public bool $touchButtonProcessing = false;
    public dynamic $touchButtonRecognizer = null;
    public int $id = 0;
    public int $lastX = 0;
    public int $lastY = 0;
    public static bool $jci_AllMotionRecognizer = false;
    public static int $index = 0;
    public static dynamic $pointCircularPool = null;

    public static function jclinit(): void {
        if (self::$jci_AllMotionRecognizer) {
            return;
        }
        self::$jci_AllMotionRecognizer = true;
        self::$pointCircularPool = (new \org\allbinary\graphics\GPointCircularPool())->jinit_GPointCircularPool_1(40);
    }

    public function initFields_AllMotionRecognizer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->touchButtonProcessing = false;
        return $this;
    }
    public function jinit_AllMotionRecognizer_0(): this {
        $this->jinit_MotionRecognizer_0();
        $this->initFields_AllMotionRecognizer();
        $this->id = (() ==> { $jt = self::$index; self::$index = \JR::i32($jt + 1); return $jt; })();
        $this->motionGestureRecognizer = (new \org\allbinary\input\motion\gesture\MotionGestureRecognizer())->jinit_MotionGestureRecognizer_1($this->id);
        $this->touchButtonRecognizer = (new \org\allbinary\input\motion\button\TouchButtonRecognizer())->jinit_TouchButtonRecognizer_0();
        return $this;
    }
    public function processStartMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        if ($this->touchButtonRecognizer->pressTouchButtonInput_3($x, $y, $deviceId)) {
            $this->touchButtonProcessing = true;
        }
        if ((!$this->touchButtonProcessing)) {
            $point = self::$pointCircularPool->getNextInstance_0();
            $point->setX_1($x);
            $point->setY_1($y);
            $this->motionGestureRecognizer->processPressedMotionEvent_3($point, $deviceId, $modifiers);
        }
    }
    public function processEndMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        if ($this->touchButtonRecognizer->releaseTouchButtonInput_3($x, $y, $deviceId)) {
        }
        if ((!$this->touchButtonProcessing)) {
            $point = self::$pointCircularPool->getNextInstance_0();
            $point->setX_1($x);
            $point->setY_1($y);
            $this->motionGestureRecognizer->processReleasedMotionEvent_3($point, $deviceId, $modifiers);
        }
        if ($this->touchButtonProcessing) {
            $this->touchButtonProcessing = false;
        }
    }
    public function processDraggedMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        if ($this->touchButtonProcessing) {
            $this->touchButtonRecognizer->pressTouchButtonInput_3($x, $y, $deviceId);
        }
        if ((!$this->touchButtonProcessing)) {
            $point = self::$pointCircularPool->getNextInstance_0();
            $point->setX_1($x);
            $point->setY_1($y);
            $this->motionGestureRecognizer->processDraggedMotionEvent_3($point, $deviceId, $modifiers);
        }
    }
    public function processMovedMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        if ((($x != $this->lastX) || ($y != $this->lastY))) {
            $this->lastX = $x;
            $this->lastY = $y;
            $point = self::$pointCircularPool->getNextInstance_0();
            $point->setX_1($x);
            $point->setY_1($y);
            $this->motionGestureRecognizer->processMovedMotionEvent_3($point, $deviceId, $modifiers);
        }
    }
    public function processScrolledMotionEvent_4(int $x, int $y, int $deviceId, int $modifiers): void {
        $point = self::$pointCircularPool->getNextInstance_0();
        $point->setX_1($x);
        $point->setY_1($y);
        $this->motionGestureRecognizer->processScrolledMotionEvent_3($point, $deviceId, $modifiers);
    }
    public function getMotionGestureRecognizer_0(): dynamic {
        return $this->motionGestureRecognizer;
    }
}

<<__DynamicallyCallable>>
function jclinit_AllMotionRecognizer(): void {
    \org\allbinary\input\motion\AllMotionRecognizer::jclinit();
}

