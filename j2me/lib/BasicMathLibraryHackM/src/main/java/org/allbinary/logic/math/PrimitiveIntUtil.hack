// Generated Code Do Not Modify
namespace org\allbinary\logic\math;

class PrimitiveIntUtil extends \java\lang\Object_ {
    public static bool $jci_PrimitiveIntUtil = false;

    public static function jclinit(): void {
        if (self::$jci_PrimitiveIntUtil) {
            return;
        }
        self::$jci_PrimitiveIntUtil = true;
    }

    public function initFields_PrimitiveIntUtil(): this {
        return $this;
    }
    public function jinit_PrimitiveIntUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PrimitiveIntUtil();
        return $this;
    }
    public static function getArrayInstance_0(): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY;
    }
    public static function getTwoDimensionalArrayInstance_0(): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY;
    }
}

<<__DynamicallyCallable>>
function jclinit_PrimitiveIntUtil(): void {
    \org\allbinary\logic\math\PrimitiveIntUtil::jclinit();
}

