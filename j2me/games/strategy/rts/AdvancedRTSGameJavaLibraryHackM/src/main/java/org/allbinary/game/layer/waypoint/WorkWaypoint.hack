// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class WorkWaypoint extends \org\allbinary\game\layer\waypoint\Waypoint {
    public static bool $jci_WorkWaypoint = false;
    public static dynamic $ID = null;

    public static function jclinit(): void {
        if (self::$jci_WorkWaypoint) {
            return;
        }
        self::$jci_WorkWaypoint = true;
        self::$ID = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(25);
    }

    public function initFields_WorkWaypoint(): this {
        return $this;
    }
    public function jinit_WorkWaypoint_1(dynamic $ownerLayer): this {
        $this->jinit_Waypoint_2($ownerLayer, \org\allbinary\media\audio\WorkSound::getInstance_0());
        $this->initFields_WorkWaypoint();
        return $this;
    }
    public function visit_1_UnitLayer(dynamic $unitLayer): void {
        if ((!\JR::same($unitLayer->getGroupInterface_0()->a[0], $this->ownerLayer->getGroupInterface_0()->a[0]))) {
            return;
        }
        $size = $this->getConnectedWaypointList_0()->size_0();
        if (($size > 0)) {
            $occupyList = $this->ownerLayer->getGeographicMapCellPositionArea_0()->getOccupyingGeographicMapCellPositionList_0();
            $outOfResources = true;
            $geologicalGeographicMapCellPosition = \JR::nul();
            $geologicalResource = \JR::nul();
            $index = $occupyList->size_0();
            for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
                $geologicalGeographicMapCellPosition = $occupyList->get_1($index);
                $geologicalResource = $geologicalGeographicMapCellPosition->getGeologicalResource_0();
                if (($geologicalResource->getTotal_0() >= 1)) {
                    $outOfResources = false;
                    $maxResourceLoad = $unitLayer->getMaxResourceLoad_0();
                    $geologicalResource->remove_1($maxResourceLoad);
                    $unitLayer->setLoad_1($maxResourceLoad);
                }
            }
            $waypointInfoHudPaintable = $this->ownerLayer->getHudPaintable_0();
            if ((\JR::same($this->ownerLayer, $waypointInfoHudPaintable->getRtsLayer_0()))) {
                $waypointInfoHudPaintable->updateSelectionInfo_0();
            }
            if ((!$outOfResources)) {
                $unitWaypointBehavior = $unitLayer->getWaypointBehavior_0();
                $rtsLayer = \JR::nul();
                while (($this->getConnectedWaypointList_0()->size_0() > 0)) {
                    $rtsLayer = $this->getConnectedWaypointList_0()->get_1(0);
                    if ($rtsLayer->isDestroyed_0()) {
                        $this->getConnectedWaypointList_0()->remove_1($rtsLayer);
                    } else {
                        $unitWaypointBehavior->insertWaypoint_2(0, $rtsLayer);
                        break;
                    }
                }
            }
        }
    }
    public function getType_0(): int {
        return 2;
    }
    public function visit_1_PathFindingLayerInterface(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'visit_1'))->invoke($this, $a1);
    }
    public function visit_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'UnitLayer') || $a1 === null)) {
            $this->visit_1_UnitLayer($a1); return;
        }
        if ((\JR::isA($a1, 'PathFindingLayerInterface') || $a1 === null)) {
            $this->visit_1_PathFindingLayerInterface($a1); return;
        }
        $this->visit_1_UnitLayer($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkWaypoint(): void {
    \org\allbinary\game\layer\waypoint\WorkWaypoint::jclinit();
}

