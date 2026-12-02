// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class WaypointBehaviorBase extends \java\lang\Object_ implements \org\allbinary\game\tick\TickableInterface {
    public dynamic $ownedWaypointList = null;
    public bool $waypointOverridesAttacking = false;
    public dynamic $waypoint = null;
    public dynamic $steeringVisitorList = null;
    public static bool $jci_WaypointBehaviorBase = false;

    public static function jclinit(): void {
        if (self::$jci_WaypointBehaviorBase) {
            return;
        }
        self::$jci_WaypointBehaviorBase = true;
    }

    public function initFields_WaypointBehaviorBase(): this {
        $this->waypointOverridesAttacking = true;
        $this->waypoint = \org\allbinary\game\layer\waypoint\WaypointBase::$NULL_WAYPOINT_BASE;
        $this->steeringVisitorList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_WaypointBehaviorBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WaypointBehaviorBase();
        $this->ownedWaypointList = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1(1);
        return $this;
    }
    public function getName_0(): dynamic {
        return \JR::getClass($this)->getName_0();
    }
    public function isRunning_0(): bool {
        return false;
    }
    public function processTick_1(dynamic $allBinaryLayerManager): void {
    }
    public function getOwnedWaypointList_0(): dynamic {
        return $this->ownedWaypointList;
    }
    public function getWaypoint_0(): dynamic {
        return $this->waypoint;
    }
    public function setWaypoint_1(dynamic $waypoint): void {
        $this->waypoint = $waypoint;
    }
    public function getSteeringVisitorList_0(): dynamic {
        return $this->steeringVisitorList;
    }
    public function getMovementLogicAsString_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isWaypointListEmptyOrOnlyTargets_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isInSensorRange_2(dynamic $layerInterface, int $targetDistance): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCurrentTargetLayerInterface_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCurrentTargetingStateString_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isTrackingWaypoint_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCurrentPathGeographicMapCellPosition_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCurrentGeographicMapCellHistory_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isWaypointOverridesAttacking_0(): bool {
        return $this->waypointOverridesAttacking;
    }
    public function getNextUnvisitedPathGeographicMapCellPosition_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function needToMove_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setWaypointPathsList_1(dynamic $waypointPathsList): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getWaypointPathsList_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setTarget_1(dynamic $layerInterface): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setTargetWithDistance_2(dynamic $layerInterface, int $anotherTargetDistance): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function clearTarget_0(): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function updatePathOnTargetMove_1(dynamic $reason): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointBehaviorBase(): void {
    \org\allbinary\game\layer\WaypointBehaviorBase::jclinit();
}

