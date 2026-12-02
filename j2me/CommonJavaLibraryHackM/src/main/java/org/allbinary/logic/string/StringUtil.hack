// Generated Code Do Not Modify
namespace org\allbinary\logic\string;

class StringUtil extends \java\lang\Object_ {
    public dynamic $INIT_STRING = null;
    public dynamic $NULL_STRING = null;
    public dynamic $EMPTY_STRING = null;
    public dynamic $ONE_EMPTY_STRING_ARRAY = null;
    public dynamic $ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = null;
    public dynamic $stringArray = null;
    public static bool $jci_StringUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StringUtil) {
            return;
        }
        self::$jci_StringUtil = true;
        self::$instance = (new \org\allbinary\logic\string\StringUtil())->jinit_StringUtil_0();
    }

    public function initFields_StringUtil(): this {
        $this->INIT_STRING = \JR::newString('');
        $this->NULL_STRING = 'null';
        $this->EMPTY_STRING = '';
        $this->ONE_EMPTY_STRING_ARRAY = \JR::arr(vec[$this->EMPTY_STRING]);
        $this->ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = \JR::newArray2(0, 0, null);
        $this->stringArray = \JR::newArray(0, null);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StringUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StringUtil();
        return $this;
    }
    public function getNonNull_1(dynamic $string): dynamic {
        return $string;
    }
    public function getArrayInstance_0(): dynamic {
        return $this->stringArray;
    }
    public function count_2(dynamic $string, int $aChar): int {
        $count = 0;
        $size = \JS::length_0($string);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if ((\JS::charAt_1($string, $index) == $aChar)) {
                $count = \JR::i32($count + 1);
            }
        }
        return $count;
    }
    public function toString_1(dynamic $anyType): dynamic {
        if (($anyType !== null)) {
            return \JV::toString_0($anyType);
        } else {
            return $this->NULL_STRING;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StringUtil(): void {
    \org\allbinary\logic\string\StringUtil::jclinit();
}

