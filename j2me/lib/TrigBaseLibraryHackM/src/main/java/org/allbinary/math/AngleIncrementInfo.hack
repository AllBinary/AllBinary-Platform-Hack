// Generated Code Do Not Modify
namespace org\allbinary\math;

class AngleIncrementInfo extends \java\lang\Object_ {
    public int $angleIncrement = 0;
    public dynamic $DOWN_FRAME = null;
    public dynamic $UP_FRAME = null;
    public dynamic $LEFT_FRAME = null;
    public dynamic $RIGHT_FRAME = null;
    public dynamic $frameUtil = null;
    public static bool $jci_AngleIncrementInfo = false;
    public static dynamic $INCREMENT = 'Inc: ';

    public static function jclinit(): void {
        if (self::$jci_AngleIncrementInfo) {
            return;
        }
        self::$jci_AngleIncrementInfo = true;
    }

    public function initFields_AngleIncrementInfo(): this {
        $this->frameUtil = \org\allbinary\math\FrameUtil::getInstance_0();
        return $this;
    }
    public function jinit_AngleIncrementInfo_1(int $angleIncrement): this {
        $this->jinit_Object_0();
        $this->initFields_AngleIncrementInfo();
        $this->angleIncrement = $angleIncrement;
        $angleFactory = \org\allbinary\math\AngleFactory::getInstance_0();
        $smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
        $this->DOWN_FRAME = $smallIntegerSingletonFactory->getAt_1(\JR::idiv($angleFactory->DOWN->getValue_0(), $this->angleIncrement));
        $this->UP_FRAME = $smallIntegerSingletonFactory->getAt_1($angleFactory->UP->getValue_0());
        $this->LEFT_FRAME = $smallIntegerSingletonFactory->getAt_1(\JR::idiv($angleFactory->LEFT->getValue_0(), $this->angleIncrement));
        $this->RIGHT_FRAME = $smallIntegerSingletonFactory->getAt_1(\JR::idiv($angleFactory->RIGHT->getValue_0(), $this->angleIncrement));
        return $this;
    }
    public function getFrameAngle_1(int $frame): int {
        return $this->frameUtil->getFrameAngle_2($frame, $this->angleIncrement);
    }
    public function getAngleIncrement_0(): int {
        return $this->angleIncrement;
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(self::$INCREMENT)->appendshort_1($this->angleIncrement)->toString_0();
    }
    public function getClosestGeneralDirection_1(int $angle): int {
        $closestDirection = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(360);
        if ((\JR::i32(\JN::intValue_0($this->UP_FRAME) - $angle) < \JR::i32(\JN::intValue_0($closestDirection) - $angle))) {
            $closestDirection = $this->UP_FRAME;
        }
        if ((\JR::i32(\JN::intValue_0($this->DOWN_FRAME) - $angle) < \JR::i32(\JN::intValue_0($closestDirection) - $angle))) {
            $closestDirection = $this->DOWN_FRAME;
        }
        if ((\JR::i32(\JN::intValue_0($this->LEFT_FRAME) - $angle) < \JR::i32(\JN::intValue_0($closestDirection) - $angle))) {
            $closestDirection = $this->LEFT_FRAME;
        }
        if ((\JR::i32(\JN::intValue_0($this->RIGHT_FRAME) - $angle) < \JR::i32(\JN::intValue_0($closestDirection) - $angle))) {
            $closestDirection = $this->RIGHT_FRAME;
        }
        return \JN::intValue_0($closestDirection);
    }
}

<<__DynamicallyCallable>>
function jclinit_AngleIncrementInfo(): void {
    \org\allbinary\math\AngleIncrementInfo::jclinit();
}

