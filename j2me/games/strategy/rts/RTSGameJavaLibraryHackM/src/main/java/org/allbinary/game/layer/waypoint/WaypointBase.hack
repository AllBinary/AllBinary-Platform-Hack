// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class WaypointBase extends \java\lang\Object_ implements \org\allbinary\logic\util\event\EventListenerInterface {
    public dynamic $connectedWaypointList = null;
    public dynamic $sound = null;
    public dynamic $allBinaryGameLayerManagerP = null;
    public static bool $jci_WaypointBase = false;
    public static dynamic $NULL_WAYPOINT_BASE = null;

    public static function jclinit(): void {
        if (self::$jci_WaypointBase) {
            return;
        }
        self::$jci_WaypointBase = true;
        self::$NULL_WAYPOINT_BASE = (new \org\allbinary\game\layer\waypoint\WaypointBase())->jinit_WaypointBase_1(\org\allbinary\media\audio\NoSound::getInstance_0());
    }

    public function initFields_WaypointBase(): this {
        $this->connectedWaypointList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->allBinaryGameLayerManagerP = \org\allbinary\game\layer\AllBinaryGameLayerManager::getNullInstance_0();
        return $this;
    }
    public function jinit_WaypointBase_1(dynamic $sound): this {
        $this->jinit_Object_0();
        $this->initFields_WaypointBase();
        $this->sound = $sound;
        return $this;
    }
    public function getSound_0(): dynamic {
        return $this->sound;
    }
    public function setAllBinaryGameLayerManager_1(dynamic $allBinaryGameLayerManager): void {
        $this->allBinaryGameLayerManagerP = $allBinaryGameLayerManager;
    }
    public function getConnectedWaypointList_0(): dynamic {
        return $this->connectedWaypointList;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function getPathFindingInfo_1(dynamic $geographicMapCellPosition): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getPathsList_3(dynamic $geographicMapCellPosition, dynamic $pathFindingInfo, dynamic $multipassState): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getPathsListRunnable_1(dynamic $geographicMapCellPosition): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getPathsListFromCacheOnly_1(dynamic $geographicMapCellPosition): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function visit_1(dynamic $unitLayer): void {
    }
    public function reset_0(): void {
    }
    public function getType_0(): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointBase(): void {
    \org\allbinary\game\layer\waypoint\WaypointBase::jclinit();
}

