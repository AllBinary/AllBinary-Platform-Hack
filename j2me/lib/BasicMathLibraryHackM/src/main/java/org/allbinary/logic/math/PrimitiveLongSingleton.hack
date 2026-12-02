// Generated Code Do Not Modify
namespace org\allbinary\logic\math;

class PrimitiveLongSingleton extends \java\lang\Object_ {
    public dynamic $UNK = null;
    public dynamic $NUMBER_ARRAY = null;
    public dynamic $NUMBER_CHAR_ARRAY = null;
    public dynamic $NUMBER_CHAR_ARRAYS = null;
    public dynamic $ZERO = null;
    public static bool $jci_PrimitiveLongSingleton = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PrimitiveLongSingleton) {
            return;
        }
        self::$jci_PrimitiveLongSingleton = true;
        self::$instance = (new \org\allbinary\logic\math\PrimitiveLongSingleton())->jinit_PrimitiveLongSingleton_0();
    }

    public function initFields_PrimitiveLongSingleton(): this {
        $this->UNK = \JR::arr(vec[85, 110, 107]);
        $this->NUMBER_ARRAY = \JR::arr(vec[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]);
        $this->NUMBER_CHAR_ARRAY = \JR::arr(vec[48, 49, 50, 51, 52, 53, 54, 55, 56, 57]);
        $this->NUMBER_CHAR_ARRAYS = \JR::arr(vec[\JR::arr(vec[48]), \JR::arr(vec[49]), \JR::arr(vec[50]), \JR::arr(vec[51]), \JR::arr(vec[52]), \JR::arr(vec[53]), \JR::arr(vec[54]), \JR::arr(vec[55]), \JR::arr(vec[56]), \JR::arr(vec[57])]);
        $this->ZERO = \JR::arr(vec[$this->NUMBER_CHAR_ARRAY->a[0]]);
        return $this;
    }

    public function jinit_PrimitiveLongSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PrimitiveLongSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getNumberFromChar_1(int $numberAsChar): int {
        $size = \JR::alen($this->NUMBER_CHAR_ARRAY);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if (($this->NUMBER_CHAR_ARRAY->a[$index] == $numberAsChar)) {
                return $this->NUMBER_ARRAY->a[$index];
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('numberAsChar was not in array: ')->appendchar_1($numberAsChar)->toString_0()));
    }
}

<<__DynamicallyCallable>>
function jclinit_PrimitiveLongSingleton(): void {
    \org\allbinary\logic\math\PrimitiveLongSingleton::jclinit();
}

