// Generated Code Do Not Modify
namespace org\allbinary\math;

class AngleFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public int $TOTAL_ANGLE = 0;
    public int $QUARTER_TOTAL_ANGLE = 0;
    public dynamic $angleArray = null;
    public int $NEGATIVE_ONE = 0;
    public dynamic $NOT_ANGLE = null;
    public dynamic $DOWN = null;
    public dynamic $UP = null;
    public dynamic $LEFT = null;
    public dynamic $RIGHT = null;
    public dynamic $frameUtil = null;
    public static bool $jci_AngleFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AngleFactory) {
            return;
        }
        self::$jci_AngleFactory = true;
        self::$instance = (new \org\allbinary\math\AngleFactory())->jinit_AngleFactory_0();
    }

    public function initFields_AngleFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->TOTAL_ANGLE = 360;
        $this->QUARTER_TOTAL_ANGLE = 90;
        $this->angleArray = \JR::newArray($this->TOTAL_ANGLE, null);
        $this->NEGATIVE_ONE = \JR::i16(-1);
        $this->NOT_ANGLE = (new \org\allbinary\math\NamedAngle())->jinit_NamedAngle_2($this->NEGATIVE_ONE, \org\allbinary\string\CommonStrings::getInstance_0()->EMPTY);
        $this->frameUtil = \org\allbinary\math\FrameUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AngleFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AngleFactory();
        $commonPhoneStrings = \org\allbinary\string\CommonPhoneStrings::getInstance_0();
        $total = \JR::i16(\JR::alen($this->angleArray));
        $this->UP = (new \org\allbinary\math\NamedAngle())->jinit_NamedAngle_2(\JR::i16(0), $commonPhoneStrings->UP);
        $this->angleArray->a[0] = $this->UP;
        $index = 1;
        for (; ($index < 90); $index = \JR::i32($index + 1)) {
            $this->angleArray->a[$index] = (new \org\allbinary\math\Angle())->jinit_Angle_1(\JR::i16($index));
        }
        $this->RIGHT = (new \org\allbinary\math\NamedAngle())->jinit_NamedAngle_2(\JR::i16(90), $commonPhoneStrings->RIGHT);
        $this->angleArray->a[90] = $this->RIGHT;
        $index = 91;
        for (; ($index < 180); $index = \JR::i32($index + 1)) {
            $this->angleArray->a[$index] = (new \org\allbinary\math\Angle())->jinit_Angle_1(\JR::i16($index));
        }
        $this->DOWN = (new \org\allbinary\math\NamedAngle())->jinit_NamedAngle_2(\JR::i16(180), $commonPhoneStrings->DOWN);
        $this->angleArray->a[180] = $this->DOWN;
        $index = 181;
        for (; ($index < 270); $index = \JR::i32($index + 1)) {
            $this->angleArray->a[$index] = (new \org\allbinary\math\Angle())->jinit_Angle_1(\JR::i16($index));
        }
        $this->LEFT = (new \org\allbinary\math\NamedAngle())->jinit_NamedAngle_2(\JR::i16(270), $commonPhoneStrings->LEFT);
        $this->angleArray->a[270] = $this->LEFT;
        $index = 271;
        for (; ($index < $total); $index = \JR::i32($index + 1)) {
            $this->angleArray->a[$index] = (new \org\allbinary\math\Angle())->jinit_Angle_1(\JR::i16($index));
        }
        return $this;
    }
    public function getAt_1(int $index): dynamic {
        $adjustedIndex = $this->frameUtil->adjustAngleToFrameAngle_1($index);
        return $this->angleArray->a[$adjustedIndex];
    }
    public function getClosestDirection_1(int $angle): dynamic {
        if ((((($angle >= 315) && ($angle < 360))) || ((($angle >= 0) && ($angle < 45))))) {
            return $this->UP;
        } else if ((($angle >= 45) && ($angle < 135))) {
            return $this->RIGHT;
        } else if ((($angle >= 135) && ($angle < 225))) {
            return $this->DOWN;
        } else if ((($angle >= 225) && ($angle < 315))) {
            return $this->LEFT;
        }
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getGeneralDirection_0(): dynamic {
        return $this->NOT_ANGLE;
    }
    public static function main_1(dynamic $args): void {
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $angleFactory = \org\allbinary\math\AngleFactory::getInstance_0();
        $index = 0;
        for (; ($index < 360); $index = \JR::i32($index + 1)) {
            $stringMaker->appendint_1($index)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->FORWARD_SLASH)->appendshort_1($angleFactory->getClosestDirection_1($index)->getValue_0())->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        }
        \org\allbinary\logic\communication\log\LogUtil::getInstance_0()->putF_3($stringMaker->toString_0(), 'main', 'main');
    }
}

<<__DynamicallyCallable>>
function jclinit_AngleFactory(): void {
    \org\allbinary\math\AngleFactory::jclinit();
}

