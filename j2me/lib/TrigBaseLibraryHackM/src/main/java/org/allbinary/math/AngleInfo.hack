// Generated Code Do Not Modify
namespace org\allbinary\math;

class AngleInfo extends \java\lang\Object_ {
    public dynamic $angleIncrementInfo = null;
    public int $angle = 0;
    public dynamic $frameUtil = null;
    public static bool $jci_AngleInfo = false;
    public static dynamic $ANGLE = 'Angle: ';

    public static function jclinit(): void {
        if (self::$jci_AngleInfo) {
            return;
        }
        self::$jci_AngleInfo = true;
    }

    public function initFields_AngleInfo(): this {
        $this->angle = 0;
        $this->frameUtil = \org\allbinary\math\FrameUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_1(int $angleIncrement): dynamic {
        return (new \org\allbinary\math\AngleInfo())->jinit_AngleInfo_1(\org\allbinary\math\AngleIncrementInfoFactory::getInstance_0()->getAt_1($angleIncrement));
    }
    public function jinit_AngleInfo_1(dynamic $angleIncrementInfo): this {
        $this->jinit_Object_0();
        $this->initFields_AngleInfo();
        $this->angleIncrementInfo = $angleIncrementInfo;
        return $this;
    }
    public function adjustAngle_1(int $frame): void {
        $newAngle = \JR::i32(\JR::i32($this->angleIncrementInfo->getAngleIncrement_0() * $frame) - 90);
        $this->setAngle_1(\JR::i16($this->frameUtil->adjustAngleToFrameAngle_1($newAngle)));
    }
    public function getAngle_0(): int {
        return $this->angle;
    }
    public function setAngle_1(int $angle): void {
        $this->angle = $angle;
    }
    public function getAngleIncrementInfo_0(): dynamic {
        return $this->angleIncrementInfo;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(self::$ANGLE);
        $stringBuffer->appendshort_1($this->angle);
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
        $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($this->getAngleIncrementInfo_0()));
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AngleInfo(): void {
    \org\allbinary\math\AngleInfo::jclinit();
}

