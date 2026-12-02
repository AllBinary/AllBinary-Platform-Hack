// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class Waypoint2LogHelper extends \java\lang\Object_ {
    public static bool $jci_Waypoint2LogHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_Waypoint2LogHelper) {
            return;
        }
        self::$jci_Waypoint2LogHelper = true;
        self::$instance = (new \org\allbinary\game\layer\waypoint\Waypoint2LogHelper())->jinit_Waypoint2LogHelper_0();
    }

    public function initFields_Waypoint2LogHelper(): this {
        return $this;
    }

    public function jinit_Waypoint2LogHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Waypoint2LogHelper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function initRange_3(dynamic $associatedAdvancedRTSGameLayer, int $closeRange, int $sensorRange): void {
    }
    public function processPossibleTarget_6(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2, dynamic $layerInterface, int $anotherTargetDistance, bool $isShorterThanCurrentTargetDistance, bool $isCurrentTargetDestroyed): void {
    }
    public function processSetTarget_4(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2, dynamic $layerInterface, int $anotherTargetDistance): void {
    }
    public function processPossibleTargetCloser_4(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2, dynamic $layerInterface, int $anotherTargetDistance): void {
    }
    public function setTarget_4(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2, dynamic $layerInterface, int $anotherTargetDistance): void {
    }
    public function setTargetPath_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function setTargetPathIgnoreNewPath_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2): void {
    }
    public function processWaypoint_4(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2, dynamic $targetLayer, int $size): void {
    }
    public function processWaypointTracked_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2): void {
    }
    public function processWaypointTrackedVisit_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $geographicMapCellPosition): void {
    }
    public function processWaypointTrackedWithoutProgress_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $reason): void {
    }
    public function wander_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function targetDestroyed_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function processTargeting_3(dynamic $associatedAdvancedRTSGameLayer, int $dx, int $dy): void {
    }
    public function processTargetingNonWayPoint_3(dynamic $associatedAdvancedRTSGameLayer, int $dx, int $dy): void {
    }
    public function removeWaypoint_4(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2, dynamic $waypointLayer, dynamic $reason): void {
    }
    public function removeWaypointList_3(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior2, dynamic $list): void {
    }
    public function removeWaypointClear_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function clearTarget_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function addWaypointFromUser_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $advancedRTSGameLayer): void {
    }
    public function targetMovedSoRetarget_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_Waypoint2LogHelper(): void {
    \org\allbinary\game\layer\waypoint\Waypoint2LogHelper::jclinit();
}

