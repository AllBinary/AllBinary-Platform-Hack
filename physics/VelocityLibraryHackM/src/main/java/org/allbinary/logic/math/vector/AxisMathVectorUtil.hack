// Generated Code Do Not Modify
namespace org\allbinary\logic\math\vector;

class AxisMathVectorUtil extends \java\lang\Object_ {
    public dynamic $noDecimalTrigTable = null;
    public static bool $jci_AxisMathVectorUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AxisMathVectorUtil) {
            return;
        }
        self::$jci_AxisMathVectorUtil = true;
        self::$instance = (new \org\allbinary\logic\math\vector\AxisMathVectorUtil())->jinit_AxisMathVectorUtil_0();
    }

    public function initFields_AxisMathVectorUtil(): this {
        $this->noDecimalTrigTable = \org\allbinary\math\NoDecimalTrigTable::getInstance_0();
        return $this;
    }

    public function jinit_AxisMathVectorUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AxisMathVectorUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function calculateX_2(int $magnitude, int $angle): int {
        return \JR::ldiv(\JR::lmul($magnitude, $this->noDecimalTrigTable->cos_1($angle)), 10);
    }
    public function calculateY_2(int $magnitude, int $angle): int {
        return \JR::ldiv(\JR::lmul($magnitude, $this->noDecimalTrigTable->sin_1($angle)), 10);
    }
    public function calculateZ_2(int $magnitude, int $otherAngle): int {
        return \JR::ldiv(\JR::lmul($magnitude, $this->noDecimalTrigTable->sin_1($otherAngle)), 10);
    }
}

<<__DynamicallyCallable>>
function jclinit_AxisMathVectorUtil(): void {
    \org\allbinary\logic\math\vector\AxisMathVectorUtil::jclinit();
}

