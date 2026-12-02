// Generated Code Do Not Modify
namespace org\allbinary\logic\math\permutations;

class ComparableObject extends \java\lang\Object_ implements \java\lang\Comparable {
    public static bool $jci_ComparableObject = false;

    public static function jclinit(): void {
        if (self::$jci_ComparableObject) {
            return;
        }
        self::$jci_ComparableObject = true;
    }

    public function initFields_ComparableObject(): this {
        return $this;
    }

    public function jinit_ComparableObject_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ComparableObject();
        return $this;
    }
    public function compareTo_1(dynamic $anyType): int {
        if ((\org\allbinary\TsUtil::getInstance_0()->hashCode_1($this) < \org\allbinary\TsUtil::getInstance_0()->hashCode_1($anyType))) {
            return -1;
        } else if ((\org\allbinary\TsUtil::getInstance_0()->hashCode_1($this) > \org\allbinary\TsUtil::getInstance_0()->hashCode_1($anyType))) {
            return 1;
        }
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_ComparableObject(): void {
    \org\allbinary\logic\math\permutations\ComparableObject::jclinit();
}

