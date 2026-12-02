// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\health;

class HealthResources extends \java\lang\Object_ {
    public dynamic $RESOURCE = null;
    public static bool $jci_HealthResources = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_HealthResources) {
            return;
        }
        self::$jci_HealthResources = true;
        self::$SINGLETON = (new \org\allbinary\game\ag\layer\pickup\health\HealthResources())->jinit_HealthResources_0();
    }

    public function initFields_HealthResources(): this {
        $this->RESOURCE = 'health_drop_20_by_20.png';
        return $this;
    }
    public function jinit_HealthResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HealthResources();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_HealthResources(): void {
    \org\allbinary\game\ag\layer\pickup\health\HealthResources::jclinit();
}

