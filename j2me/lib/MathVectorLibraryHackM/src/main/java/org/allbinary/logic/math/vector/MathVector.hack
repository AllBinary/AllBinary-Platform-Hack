// Generated Code Do Not Modify
namespace org\allbinary\logic\math\vector;

class MathVector extends \java\lang\Object_ implements \org\allbinary\logic\math\vector\MathVectorInterface {
    public dynamic $magnitudeBasicDecimal = null;
    public int $direction = 0;
    public dynamic $resultBasicDecimal = null;
    public static bool $jci_MathVector = false;

    public static function jclinit(): void {
        if (self::$jci_MathVector) {
            return;
        }
        self::$jci_MathVector = true;
    }

    public function initFields_MathVector(): this {
        return $this;
    }
    public function jinit_MathVector_2(dynamic $magnitudeBasicDecimal, int $direction): this {
        $this->jinit_Object_0();
        $this->initFields_MathVector();
        $this->magnitudeBasicDecimal = $magnitudeBasicDecimal;
        $this->direction = $direction;
        return $this;
    }
    public function getMagnitude_0(): dynamic {
        return $this->magnitudeBasicDecimal;
    }
    public function getDirection_0(): int {
        return $this->direction;
    }
    public function getResult_0(): dynamic {
        return $this->resultBasicDecimal;
    }
}

<<__DynamicallyCallable>>
function jclinit_MathVector(): void {
    \org\allbinary\logic\math\vector\MathVector::jclinit();
}

