// Generated Code Do Not Modify
namespace org\platform;

class ThreedObjResources extends \java\lang\Object_ {
    public dynamic $hashtable = null;
    public static bool $jci_ThreedObjResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ThreedObjResources) {
            return;
        }
        self::$jci_ThreedObjResources = true;
        self::$instance = (new \org\platform\ThreedObjResources())->jinit_ThreedObjResources_0();
    }

    public function initFields_ThreedObjResources(): this {
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        return $this;
    }

    public function jinit_ThreedObjResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThreedObjResources();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function get_1(dynamic $resourceName): dynamic {
        $resourceName2 = $this->hashtable->get_1($resourceName);
        if (($resourceName2 !== null)) {
            return $resourceName2;
        }
        return $resourceName;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThreedObjResources(): void {
    \org\platform\ThreedObjResources::jclinit();
}

