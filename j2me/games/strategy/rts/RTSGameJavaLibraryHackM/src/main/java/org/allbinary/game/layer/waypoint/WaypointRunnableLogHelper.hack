// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class WaypointRunnableLogHelper extends \java\lang\Object_ {
    public static bool $jci_WaypointRunnableLogHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_WaypointRunnableLogHelper) {
            return;
        }
        self::$jci_WaypointRunnableLogHelper = true;
        self::$instance = (new \org\allbinary\game\layer\waypoint\WaypointRunnableLogHelper())->jinit_WaypointRunnableLogHelper_0();
    }

    public function initFields_WaypointRunnableLogHelper(): this {
        return $this;
    }

    public function jinit_WaypointRunnableLogHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WaypointRunnableLogHelper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function start_1(dynamic $pathFindingLayerInterface): void {
    }
    public function end_1(dynamic $pathFindingLayerInterface): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointRunnableLogHelper(): void {
    \org\allbinary\game\layer\waypoint\WaypointRunnableLogHelper::jclinit();
}

