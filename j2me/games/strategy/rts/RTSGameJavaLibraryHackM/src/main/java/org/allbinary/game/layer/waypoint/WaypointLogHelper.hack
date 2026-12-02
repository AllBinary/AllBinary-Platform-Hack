// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class WaypointLogHelper extends \java\lang\Object_ {
    public static bool $jci_WaypointLogHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_WaypointLogHelper) {
            return;
        }
        self::$jci_WaypointLogHelper = true;
        self::$instance = (new \org\allbinary\game\layer\waypoint\WaypointLogHelper())->jinit_WaypointLogHelper_0();
    }

    public function initFields_WaypointLogHelper(): this {
        return $this;
    }

    public function jinit_WaypointLogHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WaypointLogHelper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function onWaypointEvent_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $advancedRTSGameLayer): void {
    }
    public function addWaypointFromBuilding_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $advancedRTSGameLayer): void {
    }
    public function addWaypointFromBuildingList_3(dynamic $associatedAdvancedRTSGameLayer, dynamic $advancedRTSGameLayer, dynamic $list): void {
    }
    public function insertWaypoint_4(dynamic $associatedAdvancedRTSGameLayer, int $index, dynamic $rtsLayer, dynamic $waypointName): void {
    }
    public function insertWaypointList_5(dynamic $associatedAdvancedRTSGameLayer, int $index, dynamic $rtsLayer, dynamic $waypointName, dynamic $list): void {
    }
    public function setRandomGeographicMapCellHistoryList_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $pathsList): void {
    }
    public function moveAwayFromBuilding_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function needToMove_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior): void {
    }
    public function setRandomGeographicMapCellHistory_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function setCurrentPathGeographicMapCellPosition_3(dynamic $associatedAdvancedRTSGameLayer, dynamic $existingCurrentPathGeographicMapCellPosition, dynamic $currentPathGeographicMapCellPosition): void {
    }
    public function setNextUnvisitedPathGeographicMapCellPosition_3(dynamic $associatedAdvancedRTSGameLayer, dynamic $existingNextUnvisitedPathGeographicMapCellPosition, dynamic $nextUnvisitedPathGeographicMapCellPosition): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointLogHelper(): void {
    \org\allbinary\game\layer\waypoint\WaypointLogHelper::jclinit();
}

