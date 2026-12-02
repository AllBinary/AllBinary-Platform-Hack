// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class NumberInSameGroupSequence extends \java\lang\Object_ {
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = null;
    public dynamic $NUMBER_ON_SAME_TEAM_SEQUENCE = null;
    public static bool $jci_NumberInSameGroupSequence = false;

    public static function jclinit(): void {
        if (self::$jci_NumberInSameGroupSequence) {
            return;
        }
        self::$jci_NumberInSameGroupSequence = true;
    }

    public function initFields_NumberInSameGroupSequence(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return (new \org\allbinary\game\ag\ai\NumberInSameGroupSequence())->jinit_NumberInSameGroupSequence_0();
    }
    public function jinit_NumberInSameGroupSequence_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NumberInSameGroupSequence();
        $smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = $smallIntegerSingletonFactory->getAt_1(100);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = $smallIntegerSingletonFactory->getAt_1(101);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = $smallIntegerSingletonFactory->getAt_1(102);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = $smallIntegerSingletonFactory->getAt_1(103);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = $smallIntegerSingletonFactory->getAt_1(104);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = $smallIntegerSingletonFactory->getAt_1(105);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = $smallIntegerSingletonFactory->getAt_1(106);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = $smallIntegerSingletonFactory->getAt_1(107);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = $smallIntegerSingletonFactory->getAt_1(108);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = $smallIntegerSingletonFactory->getAt_1(109);
        $this->NUMBER_ON_SAME_TEAM_SEQUENCE = \JR::arr(vec[$this->NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO, $this->NUMBER_ON_SAME_TEAM_SEQUENCE_ONE, $this->NUMBER_ON_SAME_TEAM_SEQUENCE_THREE, $this->NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR, $this->NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE, $this->NUMBER_ON_SAME_TEAM_SEQUENCE_SIX, $this->NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN, $this->NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT, $this->NUMBER_ON_SAME_TEAM_SEQUENCE_NINE]);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NumberInSameGroupSequence(): void {
    \org\allbinary\game\ag\ai\NumberInSameGroupSequence::jclinit();
}

