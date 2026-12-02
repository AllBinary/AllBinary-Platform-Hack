// Generated Code Do Not Modify
namespace org\allbinary;

class ThreedResources extends \java\lang\Object_ {
    public static bool $jci_ThreedResources = false;
    public static dynamic $threedResources = null;

    public static function jclinit(): void {
        if (self::$jci_ThreedResources) {
            return;
        }
        self::$jci_ThreedResources = true;
        self::$threedResources = (new \org\allbinary\ThreedResources())->jinit_ThreedResources_0();
    }

    public function initFields_ThreedResources(): this {
        return $this;
    }

    public function jinit_ThreedResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThreedResources();
        return $this;
    }
    public static function getThreedResources_0(): dynamic {
        return self::$threedResources;
    }
    public function add_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ThreedResources(): void {
    \org\allbinary\ThreedResources::jclinit();
}

