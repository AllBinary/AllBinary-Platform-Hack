// Generated Code Do Not Modify
namespace org\allbinary\math;

class FrameUtil extends \java\lang\Object_ {
    public static bool $jci_FrameUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FrameUtil) {
            return;
        }
        self::$jci_FrameUtil = true;
        self::$instance = (new \org\allbinary\math\FrameUtil())->jinit_FrameUtil_0();
    }

    public function initFields_FrameUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_FrameUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FrameUtil();
        return $this;
    }
    public function getFrameForAngle_2(int $angle, int $angleIncrement): int {
        return \JR::idiv($this->adjustAngleToFrameAngle_1($angle), $angleIncrement);
    }
    public function getFrameAngle_2(int $frame, int $angleIncrement): int {
        $frameAngle = \JR::i32(\JR::i32($angleIncrement * $frame) - 90);
        return $this->adjustAngleToFrameAngle_1($frameAngle);
    }
    public function adjustAngleToFrameAngle_1(int $currentAngle): int {
        $angleFactory = \org\allbinary\math\AngleFactory::getInstance_0();
        if (($currentAngle > 359)) {
            $currentAngle = (\JR::i32($currentAngle - $angleFactory->TOTAL_ANGLE));
            while (($currentAngle > 359)) {
                $currentAngle = (\JR::i32($currentAngle - $angleFactory->TOTAL_ANGLE));
            }
        }
        if (($currentAngle < 0)) {
            $currentAngle = (\JR::i32($currentAngle + $angleFactory->TOTAL_ANGLE));
            while (($currentAngle < 0)) {
                $currentAngle = (\JR::i32($currentAngle + $angleFactory->TOTAL_ANGLE));
            }
        }
        return $currentAngle;
    }
}

<<__DynamicallyCallable>>
function jclinit_FrameUtil(): void {
    \org\allbinary\math\FrameUtil::jclinit();
}

