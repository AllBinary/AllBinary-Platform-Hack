// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\observer;

class MotionEventCircularPool extends \java\lang\Object_ {
    public int $MIN = 0;
    public dynamic $eventPool = null;
    public static bool $jci_MotionEventCircularPool = false;

    public static function jclinit(): void {
        if (self::$jci_MotionEventCircularPool) {
            return;
        }
        self::$jci_MotionEventCircularPool = true;
    }

    public function initFields_MotionEventCircularPool(): this {
        $this->MIN = \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->LAST_MOTION->getId_0();
        $this->eventPool = (new \org\allbinary\logic\util\event\AllBinaryEventCircularPool())->jinit_AllBinaryEventCircularPool_1(\JR::i32((\JR::i32(\org\allbinary\game\input\InputFactory::getInstance_0()->MAX - 1)) - $this->MIN));
        return $this;
    }
    public static function createPool_1(int $id): dynamic {
        return (new \org\allbinary\input\motion\gesture\observer\MotionEventCircularPool())->jinit_MotionEventCircularPool_1($id);
    }
    public function jinit_MotionEventCircularPool_1(int $id): this {
        $this->jinit_Object_0();
        $this->initFields_MotionEventCircularPool();
        $this->eventPool->initAllBinaryEventCircularPool_1((new \org\allbinary\input\motion\gesture\observer\MotionEventFactory())->jinit_MotionEventFactory_2($this->eventPool, $id));
        return $this;
    }
    public function getInstance_1(dynamic $motionGestureInput): dynamic {
        return $this->eventPool->getInstance_1(\JR::i32($motionGestureInput->getId_0() - $this->MIN));
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionEventCircularPool(): void {
    \org\allbinary\input\motion\gesture\observer\MotionEventCircularPool::jclinit();
}

