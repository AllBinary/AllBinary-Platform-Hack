// Generated Code Do Not Modify
namespace org\allbinary\logic;

class StdUtil extends \java\lang\Object_ {
    public dynamic $EMPTY_VECTOR = null;
    public dynamic $NULL_TABLE = null;
    public dynamic $NULL_MAP = null;
    public static bool $jci_StdUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StdUtil) {
            return;
        }
        self::$jci_StdUtil = true;
        self::$instance = (new \org\allbinary\logic\StdUtil())->jinit_StdUtil_0();
    }

    public function initFields_StdUtil(): this {
        $this->EMPTY_VECTOR = $this->createVector_0();
        $this->NULL_TABLE = $this->createHashtable_0();
        $this->NULL_MAP = $this->createHashMap_0();
        return $this;
    }

    public function jinit_StdUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StdUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function createStack_0(): dynamic {
        return (new \org\allbinary\util\ABStack())->jinit_ABStack_0();
    }
    public function createVector_0(): dynamic {
        return (new \org\allbinary\util\ABVector())->jinit_ABVector_0();
    }
    public function createHashtable_0(): dynamic {
        return (new \org\allbinary\util\ABHashtable())->jinit_ABHashtable_0();
    }
    public function createHashMap_0(): dynamic {
        return (new \org\allbinary\util\ABHashMap())->jinit_ABHashMap_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_StdUtil(): void {
    \org\allbinary\logic\StdUtil::jclinit();
}

