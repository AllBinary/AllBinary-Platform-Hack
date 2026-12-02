// Generated Code Do Not Modify
namespace org\allbinary\game\combat\damage;

class ExplosionResources extends \java\lang\Object_ {
    public dynamic $EXPLOSION_90_RESOURCE = null;
    public dynamic $EXPLOSION_60_RESOURCE = null;
    public dynamic $HALF_EXPLOSION_RESOURCE = null;
    public dynamic $THIRD_EXPLOSION_RESOURCE = null;
    public static bool $jci_ExplosionResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ExplosionResources) {
            return;
        }
        self::$jci_ExplosionResources = true;
        self::$instance = (new \org\allbinary\game\combat\damage\ExplosionResources())->jinit_ExplosionResources_0();
    }

    public function initFields_ExplosionResources(): this {
        $this->EXPLOSION_90_RESOURCE = '/explosion_sprite_90_by_90.png';
        $this->EXPLOSION_60_RESOURCE = '/explosion_sprite_60_by_60.png';
        $this->HALF_EXPLOSION_RESOURCE = '/explosion_sprite_30_by_30.png';
        $this->THIRD_EXPLOSION_RESOURCE = '/explosion_sprite_15_by_15.png';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ExplosionResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ExplosionResources();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ExplosionResources(): void {
    \org\allbinary\game\combat\damage\ExplosionResources::jclinit();
}

