// Generated Code Do Not Modify
namespace org\allbinary\game\media\graphics\geography\map\racetrack;

class PathFinderGraphHackVisitor extends \org\allbinary\game\media\graphics\geography\map\racetrack\BasePathFinderGraphVisitor {
    public dynamic $logUtil = null;
    public static bool $jci_PathFinderGraphHackVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_PathFinderGraphHackVisitor) {
            return;
        }
        self::$jci_PathFinderGraphHackVisitor = true;
    }

    public function initFields_PathFinderGraphHackVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PathFinderGraphHackVisitor_4(dynamic $geographicMapInterface, int $edgeMinimum, int $minPathWeight, int $maxPathWeight): this {
        $this->jinit_BasePathFinderGraphVisitor_4($geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight);
        $this->initFields_PathFinderGraphHackVisitor();
        return $this;
    }
    public function visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(dynamic $graph, dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList): void {
        $this->fixStart_2($graph, $startPathFindingNodeList);
        $this->fixEnd_2($graph, $endPathFindingNodeList);
        $this->fixOverPassEdges_1($graph);
    }
    public function fixStart_2(dynamic $graph, dynamic $startPathFindingNodeList): void {
        $geographicMapCellPositionFactory = $this->geographicMapInterface->getGeographicMapCellPositionFactory_0();
        $tiledLayer = $this->geographicMapInterface->getAllBinaryTiledLayer_0();
        $index = \JR::i32($startPathFindingNodeList->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $startPathFindingNode = $startPathFindingNodeList->get_1($index);
            $geographicMapCellPosition = $startPathFindingNode->geographicMapCellPosition;
            $column = $geographicMapCellPosition->getColumn_0();
            $row = $geographicMapCellPosition->getRow_0();
            $nextRow = \JR::i32($row + 1);
            if ($tiledLayer->isOnTileLayer_2($column, $nextRow)) {
                $geographicMapCellPositionNeighbor = $geographicMapCellPositionFactory->getAt_2($column, $nextRow);
                $graph->removeEdge_2($geographicMapCellPosition, $geographicMapCellPositionNeighbor);
            }
        }
    }
    public function fixEnd_2(dynamic $graph, dynamic $endPathFindingNodeList): void {
        $geographicMapCellPositionFactory = $this->geographicMapInterface->getGeographicMapCellPositionFactory_0();
        $tiledLayer = $this->geographicMapInterface->getAllBinaryTiledLayer_0();
        $index = \JR::i32($endPathFindingNodeList->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $endPathFindingNode = $endPathFindingNodeList->get_1($index);
            $geographicMapCellPosition = $endPathFindingNode->geographicMapCellPosition;
            $graph->addVertex_1($geographicMapCellPosition);
            $column = $geographicMapCellPosition->getColumn_0();
            $row = $geographicMapCellPosition->getRow_0();
            $nextRow = \JR::i32($row + 1);
            if ($tiledLayer->isOnTileLayer_2($column, $nextRow)) {
                $geographicMapCellPositionNeighbor = $geographicMapCellPositionFactory->getAt_2($column, $nextRow);
                $graph->addEdge_2($geographicMapCellPosition, $geographicMapCellPositionNeighbor);
            }
        }
    }
    public function fixOverPassEdges_1(dynamic $graph): void {
        $geographicMapCellPositionFactory = $this->geographicMapInterface->getGeographicMapCellPositionFactory_0();
        $raceTrackGeographicMap = $this->geographicMapInterface;
        $CellPositionArray = $raceTrackGeographicMap->getRaceTrackData_0()->getOverPassGeographicMapCellPositionArray_0();
        $index = \JR::i32(\JR::alen($CellPositionArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $overPassGeographicMapCellPosition = $CellPositionArray->a[$index];
            $this->logUtil->putF_3(((('Fixing Over Pass: ' . ($overPassGeographicMapCellPosition->getColumn_0())) . ', ') . ($overPassGeographicMapCellPosition->getRow_0())), $this, 'fixOverPassEdges');
            $underPassGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt_2($overPassGeographicMapCellPosition->getColumn_0(), $overPassGeographicMapCellPosition->getRow_0());
            $rightUnderPassGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt_2(\JR::i32($overPassGeographicMapCellPosition->getColumn_0() + 1), $overPassGeographicMapCellPosition->getRow_0());
            $leftUnderPassGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt_2(\JR::i32($overPassGeographicMapCellPosition->getColumn_0() - 1), $overPassGeographicMapCellPosition->getRow_0());
            $graph->removeEdge_2($underPassGeographicMapCellPosition, $rightUnderPassGeographicMapCellPosition);
            $graph->removeEdge_2($underPassGeographicMapCellPosition, $leftUnderPassGeographicMapCellPosition);
            $graph->addVertex_1($overPassGeographicMapCellPosition);
            $graph->addEdge_2($overPassGeographicMapCellPosition, $rightUnderPassGeographicMapCellPosition);
            $graph->addEdge_2($overPassGeographicMapCellPosition, $leftUnderPassGeographicMapCellPosition);
        }
    }
    public function fixPath_3(dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList, dynamic $pathList): void {
        $index = \JR::i32($startPathFindingNodeList->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $endPathFindingNode = $endPathFindingNodeList->get_1($index);
            $startPathFindingNode = $startPathFindingNodeList->get_1($index);
            if (\org\allbinary\media\graphics\geography\map\BasicGeographicMapUtil::getInstance_0()->isSameCellPosition_2($startPathFindingNode->geographicMapCellPosition, $endPathFindingNode->geographicMapCellPosition)) {
                if ($pathList->remove_1($endPathFindingNode->geographicMapCellPosition)) {
                    $pathList->remove_1($startPathFindingNode->geographicMapCellPosition);
                    $pathList->addAt_2(0, $startPathFindingNode->geographicMapCellPosition);
                }
            }
        }
        $this->removeOverPassEdges_1($pathList);
    }
    public function removeOverPassEdges_1(dynamic $pathList): void {
        $geographicMapCellPositionFactory = $this->geographicMapInterface->getGeographicMapCellPositionFactory_0();
        $raceTrackGeographicMap = $this->geographicMapInterface;
        $CellPositionArray = $raceTrackGeographicMap->getRaceTrackData_0()->getOverPassGeographicMapCellPositionArray_0();
        $index = \JR::i32(\JR::alen($CellPositionArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $overPassGeographicMapCellPosition = $CellPositionArray->a[$index];
            $underPassGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt_2($overPassGeographicMapCellPosition->getColumn_0(), $overPassGeographicMapCellPosition->getRow_0());
            $indexOf = $pathList->indexOf_1($overPassGeographicMapCellPosition);
            if (($indexOf != -1)) {
                $pathList->set_2($indexOf, $underPassGeographicMapCellPosition);
            }
        }
    }
    public function isValid_1_GraphPath(dynamic $graphPath): bool {
        if (((($graphPath->getEdgeList_0()->size_0() > $this->edgeMinimum) && ($graphPath->getWeight_0() < $this->maxPathWeight)) && ($graphPath->getWeight_0() > $this->minPathWeight))) {
            return true;
        } else {
            return false;
        }
    }
    public function visit_3_Any_BasicArrayList_BasicArrayList(dynamic $a1, dynamic $a2, dynamic $a3): void {
        (new \ReflectionMethod(parent::class, 'visit_3_Any_BasicArrayList_BasicArrayList'))->invoke($this, $a1, $a2, $a3);
    }
    public function visit_3(dynamic $a1, dynamic $a2, dynamic $a3): void {
        if ((\JR::isA($a1, 'SimpleWeightedGraph') || $a1 === null) && (\JR::isA($a2, 'BasicArrayList') || $a2 === null) && (\JR::isA($a3, 'BasicArrayList') || $a3 === null)) {
            $this->visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList($a1, $a2, $a3); return;
        }
        if ((\JR::isA($a2, 'BasicArrayList') || $a2 === null) && (\JR::isA($a3, 'BasicArrayList') || $a3 === null)) {
            $this->visit_3_Any_BasicArrayList_BasicArrayList($a1, $a2, $a3); return;
        }
        $this->visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList($a1, $a2, $a3); return;
    }
    public function isValid_1_Any(dynamic $a1): bool {
        return \JR::dyn((new \ReflectionMethod(parent::class, 'isValid_1_Any'))->invoke($this, $a1));
    }
    public function isValid_1(dynamic $a1): bool {
        if ((\JR::isA($a1, 'GraphPath') || $a1 === null)) {
            return $this->isValid_1_GraphPath($a1);
        }
        return $this->isValid_1_Any($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFinderGraphHackVisitor(): void {
    \org\allbinary\game\media\graphics\geography\map\racetrack\PathFinderGraphHackVisitor::jclinit();
}

