// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LockedResources extends \java\lang\Object_ {
    public dynamic $LOCKED_DEMO_GAME_FEATURE_RESOURCE = null;
    public static bool $jci_LockedResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LockedResources) {
            return;
        }
        self::$jci_LockedResources = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\LockedResources())->jinit_LockedResources_0();
    }

    public function initFields_LockedResources(): this {
        $this->LOCKED_DEMO_GAME_FEATURE_RESOURCE = '/locked_demo_game_feature_64_by_64.png';
        return $this;
    }

    public function jinit_LockedResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LockedResources();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LockedResources(): void {
    \org\allbinary\logic\system\security\licensing\LockedResources::jclinit();
}

