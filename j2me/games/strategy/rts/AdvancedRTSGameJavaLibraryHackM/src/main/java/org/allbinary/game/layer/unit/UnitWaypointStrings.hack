// Generated Code Do Not Modify
namespace org\allbinary\game\layer\unit;

class UnitWaypointStrings extends \java\lang\Object_ {
    public dynamic $PATHING = null;
    public dynamic $WANDERING = null;
    public dynamic $THINKING = null;
    public dynamic $THINKING_ABOUT_TARGET = null;
    public dynamic $TARGET = null;
    public dynamic $KILL = null;
    public dynamic $STOP = null;
    public dynamic $WAYPOINT_DESTROYED_SHORT = null;
    public dynamic $WAYPOINT_DESTROYED = null;
    public dynamic $ALL_VISITED_SHORT = null;
    public dynamic $ALL_VISITED = null;
    public dynamic $ALREADY_THERE_SHORT = null;
    public dynamic $ALREADY_THERE = null;
    public dynamic $NEXT_PATH_NODE = null;
    public dynamic $_ALL_VISITED_SHORT = null;
    public dynamic $_ALREADY_THERE_SHORT = null;
    public dynamic $VISITED_MOST_OF_THE_PATH = null;
    public dynamic $RETURNING_AS_WAYPOINT_PATH_LIST = null;
    public static bool $jci_UnitWaypointStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_UnitWaypointStrings) {
            return;
        }
        self::$jci_UnitWaypointStrings = true;
        self::$instance = (new \org\allbinary\game\layer\unit\UnitWaypointStrings())->jinit_UnitWaypointStrings_0();
    }

    public function initFields_UnitWaypointStrings(): this {
        $this->PATHING = 'Pathing';
        $this->WANDERING = 'Order?';
        $this->THINKING = 'Thinking';
        $this->THINKING_ABOUT_TARGET = 'Hmmm';
        $this->TARGET = 'Target';
        $this->KILL = 'Kill!';
        $this->STOP = 'Stop';
        $this->WAYPOINT_DESTROYED_SHORT = 'Uh Oh';
        $this->WAYPOINT_DESTROYED = 'Waypoint Destroyed';
        $this->ALL_VISITED_SHORT = 'Arrived';
        $this->ALL_VISITED = 'All Visited';
        $this->ALREADY_THERE_SHORT = 'Again?';
        $this->ALREADY_THERE = 'Already There';
        $this->NEXT_PATH_NODE = (\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->NEXT) . ' Path Node');
        $this->_ALL_VISITED_SHORT = ' Arrived';
        $this->_ALREADY_THERE_SHORT = ' Again?';
        $this->VISITED_MOST_OF_THE_PATH = ' visited most of the path';
        $this->RETURNING_AS_WAYPOINT_PATH_LIST = ' returning as waypointPathsList was runningWaypointPathList';
        return $this;
    }

    public function jinit_UnitWaypointStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UnitWaypointStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_UnitWaypointStrings(): void {
    \org\allbinary\game\layer\unit\UnitWaypointStrings::jclinit();
}

