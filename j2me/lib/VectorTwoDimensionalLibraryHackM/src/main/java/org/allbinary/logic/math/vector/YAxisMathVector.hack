// Generated Code Do Not Modify
namespace org\allbinary\logic\math\vector;

class YAxisMathVector extends \org\allbinary\logic\math\vector\MathVector {
    public static bool $jci_YAxisMathVector = false;

    public static function jclinit(): void {
        if (self::$jci_YAxisMathVector) {
            return;
        }
        self::$jci_YAxisMathVector = true;
    }

    public function initFields_YAxisMathVector(): this {
        return $this;
    }
    public function jinit_YAxisMathVector_2(dynamic $magnitudeBasicDecimal, int $direction): this {
        $this->jinit_MathVector_2($magnitudeBasicDecimal, $direction);
        $this->initFields_YAxisMathVector();
        $this->calculate_0();
        return $this;
    }
    public function getResult_0(): dynamic {
        return $this->resultBasicDecimal;
    }
    public function calculate_0(): void {
        $result = \org\allbinary\logic\math\vector\YAxisMathVectorUtil::calculate_2($this->getMagnitude_0()->getUnscaled_0(), $this->getDirection_0());
        $this->resultBasicDecimal = (new \org\allbinary\logic\math\BasicDecimal())->jinit_BasicDecimal_1($result);
    }
}

<<__DynamicallyCallable>>
function jclinit_YAxisMathVector(): void {
    \org\allbinary\logic\math\vector\YAxisMathVector::jclinit();
}

