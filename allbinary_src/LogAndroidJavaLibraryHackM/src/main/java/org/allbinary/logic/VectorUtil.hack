// Generated Code Do Not Modify
namespace org\allbinary\logic;

class VectorUtil extends \java\lang\Object_ {
    public static bool $jci_VectorUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_VectorUtil) {
            return;
        }
        self::$jci_VectorUtil = true;
        self::$instance = (new \org\allbinary\logic\VectorUtil())->jinit_VectorUtil_0();
    }

    public function initFields_VectorUtil(): this {
        return $this;
    }

    public function jinit_VectorUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_VectorUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getSize_1(dynamic $anyType): int {
        $vector = $anyType;
        return $vector->size_0();
    }
    public function elementAt_2(dynamic $anyType, int $index): dynamic {
        $vector = $anyType;
        return $vector->elementAt_1($index);
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorUtil(): void {
    \org\allbinary\logic\VectorUtil::jclinit();
}

