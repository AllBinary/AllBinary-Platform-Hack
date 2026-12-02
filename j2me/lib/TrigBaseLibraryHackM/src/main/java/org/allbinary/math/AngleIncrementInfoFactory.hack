// Generated Code Do Not Modify
namespace org\allbinary\math;

class AngleIncrementInfoFactory extends \java\lang\Object_ {
    public dynamic $angleIncrementInfo = null;
    public static bool $jci_AngleIncrementInfoFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AngleIncrementInfoFactory) {
            return;
        }
        self::$jci_AngleIncrementInfoFactory = true;
        self::$instance = (new \org\allbinary\math\AngleIncrementInfoFactory())->jinit_AngleIncrementInfoFactory_0();
    }

    public function initFields_AngleIncrementInfoFactory(): this {
        $this->angleIncrementInfo = \JR::newArray(\org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, null);
        return $this;
    }

    public function jinit_AngleIncrementInfoFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AngleIncrementInfoFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getAt_1(int $angleIncrement): dynamic {
        $halfAngleIncrement = (\JR::shr($angleIncrement, 1));
        $angleIncrementInfo = \JR::nul();
        $angleIncrementInfoCanBeNull = $this->angleIncrementInfo->a[$halfAngleIncrement];
        if (($angleIncrementInfoCanBeNull === null)) {
            $angleIncrementInfo = (new \org\allbinary\math\AngleIncrementInfo())->jinit_AngleIncrementInfo_1($angleIncrement);
            $this->angleIncrementInfo->a[$halfAngleIncrement] = $angleIncrementInfo;
            return $angleIncrementInfo;
        } else {
            $angleIncrementInfo = $angleIncrementInfoCanBeNull;
        }
        return $angleIncrementInfo;
    }
}

<<__DynamicallyCallable>>
function jclinit_AngleIncrementInfoFactory(): void {
    \org\allbinary\math\AngleIncrementInfoFactory::jclinit();
}

