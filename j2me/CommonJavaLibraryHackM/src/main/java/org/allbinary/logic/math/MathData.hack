// Generated Code Do Not Modify
namespace org\allbinary\logic\math;

class MathData extends \java\lang\Object_ {
    public dynamic $EQUALS = null;
    public dynamic $PLUS = null;
    public dynamic $GREATER_THAN = null;
    public dynamic $MINUS = null;
    public dynamic $DIVIDE = null;
    public dynamic $MULTIPLY = null;
    public static bool $jci_MathData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MathData) {
            return;
        }
        self::$jci_MathData = true;
        self::$instance = (new \org\allbinary\logic\math\MathData())->jinit_MathData_0();
    }

    public function initFields_MathData(): this {
        $this->PLUS = '+';
        $this->GREATER_THAN = '>';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_MathData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MathData();
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->EQUALS = $commonSeps->EQUALS;
        $this->MINUS = $commonSeps->DASH;
        $this->DIVIDE = $commonSeps->FORWARD_SLASH;
        $this->MULTIPLY = \org\allbinary\string\CommonPhoneStrings::getInstance_0()->STAR;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MathData(): void {
    \org\allbinary\logic\math\MathData::jclinit();
}

