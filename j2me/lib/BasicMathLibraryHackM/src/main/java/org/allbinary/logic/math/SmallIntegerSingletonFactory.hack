// Generated Code Do Not Modify
namespace org\allbinary\logic\math;

class SmallIntegerSingletonFactory extends \java\lang\Object_ {
    public int $NEGATIVE_MAX = 0;
    public int $POSITIVE_MAX = 0;
    public dynamic $INTEGER_ARRAY = null;
    public dynamic $STRING_ARRAY = null;
    public int $MIN = 0;
    public int $lastMin = 0;
    public int $lastNegativeMin = 0;
    public static bool $jci_SmallIntegerSingletonFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SmallIntegerSingletonFactory) {
            return;
        }
        self::$jci_SmallIntegerSingletonFactory = true;
        self::$instance = (new \org\allbinary\logic\math\SmallIntegerSingletonFactory())->jinit_SmallIntegerSingletonFactory_0();
    }

    public function initFields_SmallIntegerSingletonFactory(): this {
        $this->NEGATIVE_MAX = 500;
        $this->POSITIVE_MAX = 0x2D1;
        $this->INTEGER_ARRAY = \JR::newArray(\JR::i32($this->NEGATIVE_MAX + $this->POSITIVE_MAX), null);
        $this->STRING_ARRAY = \JR::newArray(\JR::i32($this->NEGATIVE_MAX + $this->POSITIVE_MAX), null);
        $this->MIN = 0;
        $this->lastMin = 0;
        $this->lastNegativeMin = 0;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getMin_0(): int {
        $minAllowed = $this->getMinAllowed_0();
        if (($this->MIN <= $minAllowed)) {
            if (\org\allbinary\J2MEUtil::isJ2ME_0()) {
            } else if (\org\allbinary\AndroidUtil::isAndroid_0()) {
                $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                $logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Android InputFactory was initialized before GameMidlet: ')->appendint_1($this->MIN)->toString_0(), $this, 'getMin');
                $this->initWithRange_2(0x291, 6);
            } else {
                $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                $logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ')->appendint_1($this->MIN)->toString_0(), $this, 'getMin');
                $this->initWithRange_2(0x2D0, 6);
            }
        }
        if (($this->MIN <= $minAllowed)) {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $logUtil->put_4('This means you loaded the InputFactory before determining the platform input size requirements.', $this, 'getMin', (new \java\lang\Exception())->jinit_Exception_0());
        }
        return $this->MIN;
    }
    public function getMinAllowed_0(): int {
        if (\org\allbinary\J2MEUtil::isJ2ME_0()) {
            return 0;
        } else {
            if (\org\allbinary\AndroidUtil::isAndroid_0()) {
                return 0x101;
            } else {
                return 23;
            }
        }
    }
    public function initWithRange_2(int $value, int $negativeValue): void {
        $index = \JR::i32($value - 1);
        for (; ($index >= $this->lastMin); $index = \JR::i32($index - 1)) {
            $this->INTEGER_ARRAY->a[\JR::i32($index + $this->NEGATIVE_MAX)] = \JR::box('Integer', $index);
        }
        $index = \JR::i32($negativeValue - 1);
        for (; ($index >= $this->lastNegativeMin); $index = \JR::i32($index - 1)) {
            $this->INTEGER_ARRAY->a[$index] = \JR::box('Integer', \JR::i32(-$index));
        }
        if (($this->lastMin < $value)) {
            $this->lastMin = $value;
            $this->MIN = $value;
        }
        if (($this->lastNegativeMin < $negativeValue)) {
            $this->lastNegativeMin = $negativeValue;
        }
    }
    public function init_0(): void {
        if ((($this->lastMin < $this->POSITIVE_MAX) || ($this->lastNegativeMin < $this->NEGATIVE_MAX))) {
            $index = \JR::i32($this->POSITIVE_MAX - 1);
            for (; ($index >= $this->lastMin); $index = \JR::i32($index - 1)) {
                $this->INTEGER_ARRAY->a[\JR::i32($index + $this->NEGATIVE_MAX)] = \JR::box('Integer', $index);
            }
            $index = \JR::i32($this->NEGATIVE_MAX - 1);
            for (; ($index >= $this->lastNegativeMin); $index = \JR::i32($index - 1)) {
                $this->INTEGER_ARRAY->a[$index] = \JR::box('Integer', \JR::i32(-$index));
            }
            $this->lastMin = $this->POSITIVE_MAX;
            $this->MIN = $this->lastMin;
            $this->lastNegativeMin = $this->NEGATIVE_MAX;
        }
    }
    public function jinit_SmallIntegerSingletonFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SmallIntegerSingletonFactory();
        $this->initWithRange_2(23, 0);
        return $this;
    }
    public function getAt_1(int $index): dynamic {
        return $this->INTEGER_ARRAY->a[\JR::i32($index + $this->NEGATIVE_MAX)];
    }
    public function getAtNoThrow_1(int $index): dynamic {
        if ((\JR::i32($index + $this->NEGATIVE_MAX) > \JR::i32(\JR::alen($this->INTEGER_ARRAY) - 1))) {
            return $this->INTEGER_ARRAY->a[\JR::i32(-1 + $this->NEGATIVE_MAX)];
        }
        return $this->INTEGER_ARRAY->a[\JR::i32($index + $this->NEGATIVE_MAX)];
    }
    public function createInstance_1(int $index): dynamic {
        $integer = $this->getAt_1($index);
        if (($integer === null)) {
            $integer = \JR::box('Integer', $index);
        }
        return $integer;
    }
    public function getString_1(int $index): dynamic {
        $i = \JR::i32($index + $this->NEGATIVE_MAX);
        if (($this->STRING_ARRAY->a[$i] === null)) {
            $this->STRING_ARRAY->a[$i] = \JV::toString_0($this->INTEGER_ARRAY->a[$i]);
        }
        return $this->STRING_ARRAY->a[$i];
    }
}

<<__DynamicallyCallable>>
function jclinit_SmallIntegerSingletonFactory(): void {
    \org\allbinary\logic\math\SmallIntegerSingletonFactory::jclinit();
}

