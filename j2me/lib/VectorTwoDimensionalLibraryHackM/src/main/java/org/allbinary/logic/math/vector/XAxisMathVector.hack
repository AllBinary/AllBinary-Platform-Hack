// Generated Code Do Not Modify
namespace org\allbinary\logic\math\vector;

class XAxisMathVector extends \org\allbinary\logic\math\vector\MathVector {
    public static bool $jci_XAxisMathVector = false;

    public static function jclinit(): void {
        if (self::$jci_XAxisMathVector) {
            return;
        }
        self::$jci_XAxisMathVector = true;
    }

    public function initFields_XAxisMathVector(): this {
        return $this;
    }
    public function jinit_XAxisMathVector_2(dynamic $magnitudeBasicDecimal, int $direction): this {
        $this->jinit_MathVector_2($magnitudeBasicDecimal, $direction);
        $this->initFields_XAxisMathVector();
        $this->calculate_0();
        return $this;
    }
    public function calculate_0(): void {
        $result = \org\allbinary\logic\math\vector\YAxisMathVectorUtil::calculate_2($this->getMagnitude_0()->getUnscaled_0(), $this->getDirection_0());
        $this->resultBasicDecimal = (new \org\allbinary\logic\math\BasicDecimal())->jinit_BasicDecimal_1($result);
    }
}

<<__DynamicallyCallable>>
function jclinit_XAxisMathVector(): void {
    \org\allbinary\logic\math\vector\XAxisMathVector::jclinit();
}

