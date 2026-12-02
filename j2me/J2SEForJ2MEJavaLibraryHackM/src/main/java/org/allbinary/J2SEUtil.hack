// Generated Code Do Not Modify
namespace org\allbinary;

class J2SEUtil extends \java\lang\Object_ {
    public static bool $jci_J2SEUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_J2SEUtil) {
            return;
        }
        self::$jci_J2SEUtil = true;
        self::$instance = (new \org\allbinary\J2SEUtil())->jinit_J2SEUtil_0();
    }

    public function initFields_J2SEUtil(): this {
        return $this;
    }

    public function jinit_J2SEUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_J2SEUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getHashMapAsArray_1(dynamic $hashMap): dynamic {
        $objectArray = $hashMap->keySet_0()->toArray_0();
        return $objectArray;
    }
    public function getMapAsArray_1(dynamic $map): dynamic {
        $objectArray = $map->keySet_0()->toArray_0();
        return $objectArray;
    }
    public function getSetAsArray_1(dynamic $set): dynamic {
        $objectArray = $set->toArray_0();
        return $objectArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_J2SEUtil(): void {
    \org\allbinary\J2SEUtil::jclinit();
}

