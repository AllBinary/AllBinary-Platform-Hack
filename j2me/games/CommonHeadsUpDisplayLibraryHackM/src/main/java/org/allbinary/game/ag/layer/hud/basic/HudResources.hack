// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic;

class HudResources extends \java\lang\Object_ {
    public dynamic $RESOURCE_LIFE = null;
    public dynamic $RESOURCE_HEALTH = null;
    public static bool $jci_HudResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HudResources) {
            return;
        }
        self::$jci_HudResources = true;
        self::$instance = (new \org\allbinary\game\ag\layer\hud\basic\HudResources())->jinit_HudResources_0();
    }

    public function initFields_HudResources(): this {
        $this->RESOURCE_LIFE = '/hud_life_10_by_10.png';
        $this->RESOURCE_HEALTH = '/hud_health_10_by_10.png';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_HudResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HudResources();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HudResources(): void {
    \org\allbinary\game\ag\layer\hud\basic\HudResources::jclinit();
}

