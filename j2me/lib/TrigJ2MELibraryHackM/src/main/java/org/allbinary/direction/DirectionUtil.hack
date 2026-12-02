// Generated Code Do Not Modify
namespace org\allbinary\direction;

class DirectionUtil extends \java\lang\Object_ {
    public dynamic $directionArray = null;
    public dynamic $directionArray2 = null;
    public static bool $jci_DirectionUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DirectionUtil) {
            return;
        }
        self::$jci_DirectionUtil = true;
        self::$instance = (new \org\allbinary\direction\DirectionUtil())->jinit_DirectionUtil_0();
    }

    public function initFields_DirectionUtil(): this {
        $this->directionArray = \JR::newArray(10, null);
        $this->directionArray2 = \JR::newArray(10, null);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_DirectionUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DirectionUtil();
        $angleFactory = \org\allbinary\math\AngleFactory::getInstance_0();
        $directionFactory = \org\allbinary\direction\DirectionFactory::getInstance_0();
        $this->directionArray->a[$directionFactory->LEFT->getValue_0()] = $angleFactory->LEFT;
        $this->directionArray->a[$directionFactory->RIGHT->getValue_0()] = $angleFactory->RIGHT;
        $this->directionArray->a[$directionFactory->UP->getValue_0()] = $angleFactory->UP;
        $this->directionArray->a[$directionFactory->DOWN->getValue_0()] = $angleFactory->DOWN;
        $this->directionArray2->a[$directionFactory->LEFT->getValue_0()] = $angleFactory->LEFT;
        $this->directionArray2->a[$directionFactory->RIGHT->getValue_0()] = $angleFactory->RIGHT;
        $this->directionArray2->a[$directionFactory->UP->getValue_0()] = $angleFactory->UP;
        $this->directionArray2->a[$directionFactory->DOWN->getValue_0()] = $angleFactory->DOWN;
        return $this;
    }
    public function getAngle_1(dynamic $direction): dynamic {
        return $this->directionArray2->a[$direction->getValue_0()];
    }
    public function getFrameAngle_1(dynamic $direction): dynamic {
        return $this->directionArray->a[$direction->getValue_0()];
    }
}

<<__DynamicallyCallable>>
function jclinit_DirectionUtil(): void {
    \org\allbinary\direction\DirectionUtil::jclinit();
}

