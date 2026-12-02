// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class WaypointInfoHudPaintableSingleton extends \java\lang\Object_ {
    public static bool $jci_WaypointInfoHudPaintableSingleton = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_WaypointInfoHudPaintableSingleton) {
            return;
        }
        self::$jci_WaypointInfoHudPaintableSingleton = true;
        self::$instance = (new \org\allbinary\game\layer\waypoint\WaypointInfoHudPaintable())->jinit_WaypointInfoHudPaintable_0();
    }

    public function initFields_WaypointInfoHudPaintableSingleton(): this {
        return $this;
    }

    public function jinit_WaypointInfoHudPaintableSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WaypointInfoHudPaintableSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointInfoHudPaintableSingleton(): void {
    \org\allbinary\game\layer\waypoint\WaypointInfoHudPaintableSingleton::jclinit();
}

