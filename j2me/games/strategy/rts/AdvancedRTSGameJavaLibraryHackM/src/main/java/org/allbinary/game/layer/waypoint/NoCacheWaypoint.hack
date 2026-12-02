// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class NoCacheWaypoint extends \org\allbinary\game\layer\waypoint\WaypointBase implements \org\allbinary\game\layer\building\event\BuildingEventListenerInterface {
    public dynamic $ownerLayer = null;
    public static bool $jci_NoCacheWaypoint = false;

    public static function jclinit(): void {
        if (self::$jci_NoCacheWaypoint) {
            return;
        }
        self::$jci_NoCacheWaypoint = true;
    }

    public function initFields_NoCacheWaypoint(): this {
        return $this;
    }
    public function jinit_NoCacheWaypoint_2(dynamic $ownerLayer, dynamic $sound): this {
        $this->jinit_WaypointBase_1($sound);
        $this->initFields_NoCacheWaypoint();
        $this->ownerLayer = $ownerLayer;
        return $this;
    }
    public function setAllBinaryGameLayerManager_1(dynamic $allBinaryGameLayerManager): void {
        parent::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
    }
    public function releaseCachedPaths_0(): void {
    }
    public function getPathsListFromCacheOnly_1(dynamic $geographicMapCellPosition): dynamic {
        return \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
    }
    public function getPathsListRunnable_1(dynamic $geographicMapCellPosition): dynamic {
        return $this->createPaths_1($geographicMapCellPosition);
    }
    public function getEndGeographicMapCellPosition_1(dynamic $startGeographicMapCellPosition): dynamic {
        $endList = $this->ownerLayer->getEndGeographicMapCellPositionList_0();
        $endGeographicMapCellPosition = \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getRandom_1($endList);
        if (($startGeographicMapCellPosition === $endGeographicMapCellPosition)) {
            $index = \JR::i32($endList->size_0() - 1);
            for (; ($index >= 0); $index = \JR::i32($index - 1)) {
                $endGeographicMapCellPosition = $endList->get_1($index);
                if (($startGeographicMapCellPosition !== $endGeographicMapCellPosition)) {
                    break;
                }
            }
        }
        return $endGeographicMapCellPosition;
    }
    public function createPaths_1(dynamic $startGeographicMapCellPosition): dynamic {
        $endGeographicMapCellPosition = $this->getEndGeographicMapCellPosition_1($startGeographicMapCellPosition);
        if (($endGeographicMapCellPosition === null)) {
            return \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
        }
        if (($startGeographicMapCellPosition === $endGeographicMapCellPosition)) {
            if ($this->ownerLayer->shouldHandleStartSameAsEnd_0()) {
                return \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Start should not be End: ' . \JR::str($endGeographicMapCellPosition))));
            }
        }
        $geographicMapCompositeInterface = $this->allBinaryGameLayerManagerP;
        $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
        $raceTrackGeographicMap = $geographicMapInterface;
        $raceTrackGeographicMapCellTypeFactory = $raceTrackGeographicMap->getGeographicMapCellTypeFactory_0();
        $customMapGenerator = $raceTrackGeographicMap->getCustomMapGenerator_0();
        $customMapGenerator->copyMapIntoCustomMap_0();
        $customMapArray = $customMapGenerator->getCustomMapArray_0();
        $customMapArray->a[$startGeographicMapCellPosition->getRow_0()]->a[$startGeographicMapCellPosition->getColumn_0()] = $raceTrackGeographicMapCellTypeFactory->getStartType_0();
        $customMapArray->a[$endGeographicMapCellPosition->getRow_0()]->a[$endGeographicMapCellPosition->getColumn_0()] = $raceTrackGeographicMapCellTypeFactory->getEndType_0();
        $pathFindingInfo = \org\allbinary\game\media\graphics\geography\map\racetrack\PathFindingInfoFactory::getInstance_0()->getInstancePathFindingInfo_2($raceTrackGeographicMap, $customMapArray);
        $list = \org\allbinary\media\graphics\geography\pathfinding\PathGenerator::getInstance_0()->getInstanceNoCache_3($geographicMapInterface, $pathFindingInfo, 2);
        if (($list->size_0() < 1)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Path may have been cleared by clearing caching'));
        }
        return $list;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onBuildingEvent_1(dynamic $event): void {
    }
    public function reset_0(): void {
        $this->getConnectedWaypointList_0()->clear_0();
    }
    public function visit_1(dynamic $unitLayer): void {
        if ((!\JR::same($unitLayer->getGroupInterface_0()->a[0], $this->ownerLayer->getGroupInterface_0()->a[0]))) {
            return;
        }
        $size = $this->getConnectedWaypointList_0()->size_0();
        if (($size > 0)) {
            $unitWaypointBehavior = $unitLayer->getWaypointBehavior_0();
            while (($this->getConnectedWaypointList_0()->size_0() > 0)) {
                $rtsLayer = $this->getConnectedWaypointList_0()->get_1(0);
                if ($rtsLayer->isDestroyed_0()) {
                    $this->getConnectedWaypointList_0()->remove_1($rtsLayer);
                } else {
                    $unitLayer->handleCost_1($this->ownerLayer);
                    $unitWaypointBehavior->insertWaypoint_2(0, $rtsLayer);
                    break;
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_NoCacheWaypoint(): void {
    \org\allbinary\game\layer\waypoint\NoCacheWaypoint::jclinit();
}

