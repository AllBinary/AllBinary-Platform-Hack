// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class RTSGameStrings extends \java\lang\Object_ {
    public dynamic $DRAG_TO_SPOT = null;
    public dynamic $NOT_YOURS = null;
    public dynamic $NEW_UNIT = null;
    public dynamic $NEW_WAYPOINT = null;
    public dynamic $BUILDING = null;
    public dynamic $UPGRADE = null;
    public dynamic $DOWNGRADE = null;
    public dynamic $NO_MONEY = null;
    public dynamic $SPOT_TAKEN = null;
    public dynamic $BUILDING_COLLISION = null;
    public dynamic $STRUCTURE_TO_CLOSE = null;
    public dynamic $MAP_EDGE = null;
    public dynamic $ROAD_COLLISION = null;
    public dynamic $SELECT_BUILD_SPOT = null;
    public dynamic $BUILD_ON_PATH = null;
    public dynamic $DRAGGABLE = null;
    public static bool $jci_RTSGameStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RTSGameStrings) {
            return;
        }
        self::$jci_RTSGameStrings = true;
        self::$instance = (new \org\allbinary\game\layer\RTSGameStrings())->jinit_RTSGameStrings_0();
    }

    public function initFields_RTSGameStrings(): this {
        $this->DRAG_TO_SPOT = 'Please Drag';
        $this->NOT_YOURS = 'Not Yours';
        $this->NEW_UNIT = 'New Unit';
        $this->NEW_WAYPOINT = 'New Waypoint';
        $this->BUILDING = 'Building';
        $this->UPGRADE = 'Upgrading';
        $this->DOWNGRADE = 'Downgrading';
        $this->NO_MONEY = 'Not Enough Money';
        $this->SPOT_TAKEN = 'Spot Taken';
        $this->BUILDING_COLLISION = 'Building Collision';
        $this->STRUCTURE_TO_CLOSE = 'Building To Close';
        $this->MAP_EDGE = 'Map Edge';
        $this->ROAD_COLLISION = 'Road Collision';
        $this->SELECT_BUILD_SPOT = 'Select Build Spot';
        $this->BUILD_ON_PATH = 'Not On Path';
        $this->DRAGGABLE = 'Draggable';
        return $this;
    }

    public function jinit_RTSGameStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RTSGameStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSGameStrings(): void {
    \org\allbinary\game\layer\RTSGameStrings::jclinit();
}

