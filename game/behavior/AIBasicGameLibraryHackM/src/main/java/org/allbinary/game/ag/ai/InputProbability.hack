// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class InputProbability extends \java\lang\Object_ {
    public dynamic $likelyhoodIntegerArray = null;
    public dynamic $repeatLikelyhoodIntegerArray = null;
    public int $max = 0;
    public dynamic $timeDelayHelper = null;
    public static bool $jci_InputProbability = false;
    public static dynamic $INPUT_PROBABILITY = null;

    public static function jclinit(): void {
        if (self::$jci_InputProbability) {
            return;
        }
        self::$jci_InputProbability = true;
        self::$INPUT_PROBABILITY = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0);
    }

    public function initFields_InputProbability(): this {
        return $this;
    }
    public function jinit_InputProbability_4(dynamic $likelyhoodIntegerArray, dynamic $repeatLikelyhoodIntegerArray, int $max, dynamic $timeDelayHelper): this {
        $this->jinit_Object_0();
        $this->initFields_InputProbability();
        $this->likelyhoodIntegerArray = $likelyhoodIntegerArray;
        $this->repeatLikelyhoodIntegerArray = $repeatLikelyhoodIntegerArray;
        $this->max = $max;
        $this->timeDelayHelper = $timeDelayHelper;
        return $this;
    }
    public function getLikelyhoodIntegerArray_0(): dynamic {
        return $this->likelyhoodIntegerArray;
    }
    public function getRepeatLikelyhoodIntegerArray_0(): dynamic {
        return $this->repeatLikelyhoodIntegerArray;
    }
    public function getMax_0(): int {
        return $this->max;
    }
    public function getTimeDelayHelper_0(): dynamic {
        return $this->timeDelayHelper;
    }
    public function toHashtable_0(): dynamic {
        $hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        $hashtable->put_2(self::$INPUT_PROBABILITY, $this);
        return $hashtable;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputProbability(): void {
    \org\allbinary\game\ag\ai\InputProbability::jclinit();
}

