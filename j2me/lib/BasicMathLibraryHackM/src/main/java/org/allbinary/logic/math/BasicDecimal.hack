// Generated Code Do Not Modify
namespace org\allbinary\logic\math;

class BasicDecimal extends \java\lang\Object_ {
    public int $units = 0;
    public int $scaled = 0;
    public int $factor = 0;
    public int $factorValue = 0;
    public static bool $jci_BasicDecimal = false;
    public static dynamic $ZERO_BIGDECIMAL = null;

    public static function jclinit(): void {
        if (self::$jci_BasicDecimal) {
            return;
        }
        self::$jci_BasicDecimal = true;
        self::$ZERO_BIGDECIMAL = (new \org\allbinary\logic\math\BasicDecimal())->jinit_BasicDecimal_1(0);
    }

    public function initFields_BasicDecimal(): this {
        $this->factor = \org\allbinary\logic\math\ScaleFactorFactory::getInstance_0()->DEFAULT_SCALE_FACTOR;
        $this->factorValue = \org\allbinary\logic\math\ScaleFactorFactory::getInstance_0()->DEFAULT_SCALE_VALUE;
        return $this;
    }
    public static function createBigDecimal_1(dynamic $bigDecimal): dynamic {
        return (new \org\allbinary\logic\math\BasicDecimal())->jinit_BasicDecimal_1($bigDecimal->getUnscaled_0());
    }
    public function jinit_BasicDecimal_1(int $units): this {
        $this->jinit_Object_0();
        $this->initFields_BasicDecimal();
        $this->units = $units;
        $this->updateScaled_0();
        return $this;
    }
    public function setint_1(int $value): void {
        $this->units = $value;
        $this->updateScaled_0();
    }
    public function setlong_1(int $value): void {
        $this->units = $value;
        $this->updateScaled_0();
    }
    public function set_1(dynamic $bigDecimal): void {
        $this->units = $bigDecimal->getUnscaled_0();
        $this->updateScaled_0();
    }
    public function addint_1(int $value): void {
        $this->units = \JR::ladd($this->units, $value);
        $this->updateScaled_0();
    }
    public function addlong_1(int $value): void {
        $this->units = \JR::ladd($this->units, $value);
        $this->updateScaled_0();
    }
    public function add_1(dynamic $bigDecimal): void {
        $this->units = \JR::ladd($this->units, $bigDecimal->getUnscaled_0());
        $this->updateScaled_0();
    }
    public function subtractint_1(int $value): void {
        $this->units = \JR::lsub($this->units, $value);
        $this->updateScaled_0();
    }
    public function subtractlong_1(int $value): void {
        $this->units = \JR::lsub($this->units, $value);
        $this->updateScaled_0();
    }
    public function subtract_1(dynamic $bigDecimal): void {
        $this->units = \JR::lsub($this->units, $bigDecimal->getUnscaled_0());
        $this->updateScaled_0();
    }
    public function multiplyint_1(int $value): void {
        $this->units = \JR::lmul($this->units, $value);
        $this->updateScaled_0();
    }
    public function multiplylong_1(int $value): void {
        $this->units = \JR::lmul($this->units, $value);
        $this->updateScaled_0();
    }
    public function multiply_1(dynamic $bigDecimal): void {
        $this->units = \JR::lmul($this->units, $bigDecimal->getUnscaled_0());
        $this->updateScaled_0();
    }
    public function divideint_1(int $value): void {
        $this->units = \JR::ldiv($this->units, $value);
        $this->updateScaled_0();
    }
    public function dividelong_1(int $value): void {
        $this->units = \JR::ldiv($this->units, $value);
        $this->updateScaled_0();
    }
    public function divide_1(dynamic $bigDecimal): void {
        $this->units = \JR::ldiv($this->units, $bigDecimal->getUnscaled_0());
        $this->updateScaled_0();
    }
    public function getUnscaled_0(): int {
        return $this->units;
    }
    public function updateScaled_0(): void {
        $this->scaled = \JR::i32((\JR::ldiv($this->units, $this->factorValue)));
    }
    public function getScaled_0(): int {
        return $this->scaled;
    }
    public function toString_0(): dynamic {
        return \java\lang\Long::toString_1($this->units);
    }
    public function getScaledFactor_0(): int {
        return $this->factor;
    }
    public function getScaledFactorValue_0(): int {
        return $this->factorValue;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicDecimal(): void {
    \org\allbinary\logic\math\BasicDecimal::jclinit();
}

