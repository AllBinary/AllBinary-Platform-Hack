// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class WaypointPathRunnableBase extends \java\lang\Object_ implements \org\allbinary\thread\RunnableInterface, \org\allbinary\thread\PriorityRunnable {
    public dynamic $layerDistanceUtil = null;
    public dynamic $pathFindingLayer = null;
    public dynamic $targetPathFindingLayer = null;
    public int $priorityP = 0;
    public bool $runningP = false;
    public static bool $jci_WaypointPathRunnableBase = false;

    public static function jclinit(): void {
        if (self::$jci_WaypointPathRunnableBase) {
            return;
        }
        self::$jci_WaypointPathRunnableBase = true;
    }

    public function initFields_WaypointPathRunnableBase(): this {
        $this->layerDistanceUtil = \org\allbinary\math\LayerDistanceUtil::getInstance_0();
        $this->pathFindingLayer = \org\allbinary\game\layer\NullPathFindingLayer::$NULL_PATH_FINDING_LAYER;
        $this->targetPathFindingLayer = \org\allbinary\game\layer\NullPathFindingLayer::$NULL_PATH_FINDING_LAYER;
        $this->priorityP = \java\lang\Integer::$MAX_VALUE;
        return $this;
    }

    public function jinit_WaypointPathRunnableBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WaypointPathRunnableBase();
        return $this;
    }
    public function isRunning_0(): bool {
        return $this->runningP;
    }
    public function setRunning_1(bool $isRunning): void {
        $this->runningP = $isRunning;
    }
    public function setThread_1(dynamic $thread): void {
    }
    public function setTargetLayer_1(dynamic $waypointLayer): void {
        $this->targetPathFindingLayer = $waypointLayer;
        $this->setPriority_0();
    }
    public function setPriority_0(): void {
        $pathFindingLayer = $this->pathFindingLayer;
        $targetLayer = $this->targetPathFindingLayer;
        if (($targetLayer !== null)) {
            $distance = $this->layerDistanceUtil->getDistance_2($targetLayer, $pathFindingLayer);
            $distanceCategory = \JR::idiv($distance, 70);
            $this->priorityP = $distanceCategory;
        }
    }
    public function getTargetLayer_0(): dynamic {
        return $this->targetPathFindingLayer;
    }
    public function setUnitLayer_1(dynamic $unitLayer): void {
        $this->pathFindingLayer = $unitLayer;
    }
    public function getPriority_0(): int {
        return $this->priorityP;
    }
    public function isDone_0(): bool {
        return true;
    }
    public function run_0(): void {
    }
    public function reset_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointPathRunnableBase(): void {
    \org\allbinary\game\layer\WaypointPathRunnableBase::jclinit();
}

