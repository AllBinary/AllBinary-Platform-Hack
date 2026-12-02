// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class Driver extends \java\lang\Object_ {
    public dynamic $turnSpeed = null;
    public dynamic $trackPathSelectionSkill = null;
    public dynamic $aggression = null;
    public static bool $jci_Driver = false;
    public static dynamic $NULL_DRIVER = null;

    public static function jclinit(): void {
        if (self::$jci_Driver) {
            return;
        }
        self::$jci_Driver = true;
        self::$NULL_DRIVER = (new \org\allbinary\game\layer\Driver())->jinit_Driver_3(\org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0), \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0), (new \org\allbinary\game\layer\Aggression())->jinit_Aggression_3(\org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0), \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0), \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0)));
    }

    public function initFields_Driver(): this {
        $this->turnSpeed = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0);
        $this->trackPathSelectionSkill = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0);
        return $this;
    }
    public function jinit_Driver_3(dynamic $turnSpeed, dynamic $trackPathSelectionSkill, dynamic $aggression): this {
        $this->jinit_Object_0();
        $this->initFields_Driver();
        $this->setTurnSpeed_1($turnSpeed);
        $this->setTrackPathSelectionSkill_1($trackPathSelectionSkill);
        $this->aggression = $aggression;
        return $this;
    }
    public function getTurnSpeed_0(): dynamic {
        return $this->turnSpeed;
    }
    public function setTurnSpeed_1(dynamic $turnSpeed): void {
        $this->turnSpeed = $turnSpeed;
    }
    public function getTrackPathSelectionSkill_0(): dynamic {
        return $this->trackPathSelectionSkill;
    }
    public function setTrackPathSelectionSkill_1(dynamic $trackPathSelectionSkill): void {
        $this->trackPathSelectionSkill = $trackPathSelectionSkill;
    }
    public function getAggression_0(): dynamic {
        return $this->aggression;
    }
    public function setAggression_1(dynamic $aggression): void {
        $this->aggression = $aggression;
    }
}

<<__DynamicallyCallable>>
function jclinit_Driver(): void {
    \org\allbinary\game\layer\Driver::jclinit();
}

