// Generated Code Do Not Modify
namespace org\allbinary\game\input\form;

class PrimaryWaypointHelper extends \java\lang\Object_ {
    public dynamic $waypointLayer = null;
    public static bool $jci_PrimaryWaypointHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PrimaryWaypointHelper) {
            return;
        }
        self::$jci_PrimaryWaypointHelper = true;
        self::$instance = (new \org\allbinary\game\input\form\PrimaryWaypointHelper())->jinit_PrimaryWaypointHelper_0();
    }

    public function initFields_PrimaryWaypointHelper(): this {
        $this->waypointLayer = \org\allbinary\game\layer\NullPathFindingLayer::$NULL_PATH_FINDING_LAYER;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_PrimaryWaypointHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PrimaryWaypointHelper();
        return $this;
    }
    public function getWaypointLayer_0(): dynamic {
        return $this->waypointLayer;
    }
    public function setWaypointLayer_1(dynamic $waypointLayer): void {
        $this->waypointLayer = $waypointLayer;
    }
}

<<__DynamicallyCallable>>
function jclinit_PrimaryWaypointHelper(): void {
    \org\allbinary\game\input\form\PrimaryWaypointHelper::jclinit();
}

