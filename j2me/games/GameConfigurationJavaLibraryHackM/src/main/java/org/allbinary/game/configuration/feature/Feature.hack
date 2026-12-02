// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class Feature extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_Feature = false;
    public static dynamic $hashtable = null;

    public static function jclinit(): void {
        if (self::$jci_Feature) {
            return;
        }
        self::$jci_Feature = true;
        self::$hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
    }

    public function initFields_Feature(): this {
        return $this;
    }
    public function jinit_Feature_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_Feature();
        $this->name = $name;
        \org\allbinary\game\configuration\feature\Feature::add_2($name, $this);
        \org\allbinary\game\configuration\event\ChangedGameFeatureListener::getInstance_0()->add_1($this);
        return $this;
    }
    public static function getInstance_1(dynamic $name): dynamic {
        return self::$hashtable->get_1($name);
    }
    public static function add_2(dynamic $name, dynamic $gameFeature): void {
        self::$hashtable->put_2($name, $gameFeature);
    }
    public function toString_0(): dynamic {
        return $this->getName_0();
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_Feature(): void {
    \org\allbinary\game\configuration\feature\Feature::jclinit();
}

