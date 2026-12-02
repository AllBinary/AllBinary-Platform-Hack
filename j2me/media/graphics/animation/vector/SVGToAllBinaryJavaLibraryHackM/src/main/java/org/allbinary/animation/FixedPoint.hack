// Generated Code Do Not Modify
namespace org\allbinary\animation;

class FixedPoint extends \java\lang\Object_ {
    public int $ONE = 0;
    public static bool $jci_FixedPoint = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FixedPoint) {
            return;
        }
        self::$jci_FixedPoint = true;
        self::$instance = (new \org\allbinary\animation\FixedPoint())->jinit_FixedPoint_0();
    }

    public function initFields_FixedPoint(): this {
        $this->ONE = \JR::shl(1, 16);
        return $this;
    }

    public function jinit_FixedPoint_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FixedPoint();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function toFixed_1_double(num $val): int {
        return \JR::d2i((($val * 65536.0)));
    }
    public function toFixed_1_float(num $val): int {
        return \JR::d2i((\JR::f32($val * \JR::f32(65536.0))));
    }
    public function mul_2(int $a, int $b): int {
        return \JR::i32((\JR::lshr((\JR::lmul($a, $b)), 16)));
    }
    public function div_2(int $a, int $b): int {
        return \JR::i32((\JR::ldiv((\JR::lshl(($a), 16)), $b)));
    }
    public function toInt_1(int $fixed): int {
        return \JR::shr($fixed, 16);
    }
    public function toFixed_1(num $a1): int {
        if (\JR::isNum($a1)) {
            return $this->toFixed_1_double($a1);
        }
        if (\JR::isNum($a1)) {
            return $this->toFixed_1_float($a1);
        }
        return $this->toFixed_1_double($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_FixedPoint(): void {
    \org\allbinary\animation\FixedPoint::jclinit();
}

