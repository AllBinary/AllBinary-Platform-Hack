// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class PathFinder extends \org\allbinary\media\graphics\geography\pathfinding\GeographicPathFinderBase {
    public dynamic $logUtil = null;
    public dynamic $basicArrayListUtil = null;
    public dynamic $mathUtil = null;
    public dynamic $openPriorityQueue = null;
    public dynamic $closedSet = null;
    public dynamic $geographicMapInterface = null;
    public dynamic $costArray = null;
    public static bool $jci_PathFinder = false;

    public static function jclinit(): void {
        if (self::$jci_PathFinder) {
            return;
        }
        self::$jci_PathFinder = true;
    }

    public function initFields_PathFinder(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicArrayListUtil = \org\allbinary\util\BasicArrayListUtil::getInstance_0();
        $this->mathUtil = \org\allbinary\logic\math\MathUtil::getInstance_0();
        $this->openPriorityQueue = (new \org\allbinary\util\ABPriorityQueue())->jinit_ABPriorityQueue_0();
        $this->closedSet = (new \org\allbinary\util\ABHashSet())->jinit_ABHashSet_0();
        $this->geographicMapInterface = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
        $this->costArray = \org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCost::$NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;
        return $this;
    }

    public function jinit_PathFinder_0(): this {
        $this->jinit_GeographicPathFinderBase_0();
        $this->initFields_PathFinder();
        return $this;
    }
    public function init_1(dynamic $geographicMapInterface): void {
        $this->geographicMapInterface = $geographicMapInterface;
        $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $this->costArray = \JR::newArray2($tiledLayer->getColumns_0(), $tiledLayer->getRows_0(), null);
        $basicGeographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory_0();
        $node = \JR::nul();
        $sizeX = \JR::alen($this->costArray);
        $sizeY = \JR::alen($this->costArray->a[0]);
        $column = 0;
        for (; ($column < $sizeX); $column = \JR::i32($column + 1)) {
            $row = 0;
            for (; ($row < $sizeY); $row = \JR::i32($row + 1)) {
                $geographicMapCellType = $geographicMapInterface->getCellTypeAt_1($basicGeographicMapCellPositionFactory->getAt_2($column, $row));
                $raceTrackGeographicMapCellType = $geographicMapCellType;
                $node = (new \org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCost())->jinit_PathFindingNodeCost_3(\org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT, $basicGeographicMapCellPositionFactory->getAt_2($column, $row), (new \org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCostInfo())->jinit_PathFindingNodeCostInfo_2($raceTrackGeographicMapCellType->getTravelCost_0(), -1));
                $this->costArray->a[$column]->a[$row] = $node;
            }
        }
    }
    public function searchTotalPath_3(dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList, int $totalPaths): dynamic {
        try {
            return $this->search_2($startPathFindingNodeList->get_1(0), $endPathFindingNodeList->get_1(0));
        } catch (\Throwable $jxN72373) {
            $jcN72373 = \JR::caught($jxN72373);
            if (($jcN72373 is \java\lang\Exception)) {
                $e = $jcN72373;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'search', $e);
            return $this->basicArrayListUtil->getImmutableInstance_0();
            } else {
                throw $jxN72373;
            }
        }
    }
    public function searchTotalPathN_4(dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList, int $totalPaths, dynamic $multipassState): dynamic {
        if (($multipassState->step == 0)) {
            $multipassState->step = \JR::i32($multipassState->step + 1);
        } else if (($multipassState->step == 1)) {
            $this->searchStart_3($startPathFindingNodeList->get_1(0), $endPathFindingNodeList->get_1(0), $multipassState);
        } else if (($multipassState->step == 2)) {
            return $this->searchN_3($startPathFindingNodeList->get_1(0), $endPathFindingNodeList->get_1(0), $multipassState);
        }
        return $this->basicArrayListUtil->getImmutableInstance_0();
    }
    public function search_2(dynamic $startPathFindingNode, dynamic $endPathFindingNode): dynamic {
        $list = $this->findPath_2($startPathFindingNode->geographicMapCellPosition, $endPathFindingNode->geographicMapCellPosition);
        $pathList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $pathList->add_1($list);
        return $pathList;
    }
    public function searchStart_3(dynamic $startPathFindingNode, dynamic $endPathFindingNode, dynamic $multipassState): void {
        $this->findPathStart_3($startPathFindingNode->geographicMapCellPosition, $endPathFindingNode->geographicMapCellPosition, $multipassState);
    }
    public function searchN_3(dynamic $startPathFindingNode, dynamic $endPathFindingNode, dynamic $multipassState): dynamic {
        $list = $this->findPathEnd_3($startPathFindingNode->geographicMapCellPosition, $endPathFindingNode->geographicMapCellPosition, $multipassState);
        if (($list === null)) {
            return $this->basicArrayListUtil->getImmutableInstance_0();
        }
        $pathList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $pathList->add_1($list);
        $multipassState->iteration = 0;
        $multipassState->step = 0;
        return $pathList;
    }
    public function findPath_2(dynamic $start, dynamic $target): dynamic {
        $this->openPriorityQueue->clear_0();
        $this->closedSet->clear_0();
        $discoveryCalculation = 0;
        $node = \JR::nul();
        $targetColumn = $target->getColumn_0();
        $targetRow = $target->getRow_0();
        $sizeX = \JR::alen($this->costArray);
        $sizeY = \JR::alen($this->costArray->a[0]);
        $column = 0;
        for (; ($column < $sizeX); $column = \JR::i32($column + 1)) {
            $row = 0;
            for (; ($row < $sizeY); $row = \JR::i32($row + 1)) {
                $discoveryCalculation = \JR::ladd($this->mathUtil->abs_1(\JR::i32($column - $targetColumn)), $this->mathUtil->abs_1(\JR::i32($row - $targetRow)));
                $node = $this->costArray->a[$column]->a[$row];
                $node->pathFindingNodeCostInfoP->totalCostP = 0;
                $node->pathFindingNodeCostInfoP->costToEndP = $discoveryCalculation;
            }
        }
        $startNode = $this->costArray->a[$start->getColumn_0()]->a[$start->getRow_0()];
        $this->openPriorityQueue->add_1($startNode);
        $geographicMapInterface = $this->geographicMapInterface;
        $basicGeographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory_0();
        $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $targetNode = $this->costArray->a[$target->getColumn_0()]->a[$target->getRow_0()];
        $current = \JR::nul();
        do {
            $current = $this->openPriorityQueue->poll_0();
            $this->closedSet->add_1($current);
            if ($current->equals_1($targetNode)) {
                return $this->extractPath_2($start, $current);
            }
            $neighbor = \JR::nul();
            $neighborInfo = \JR::nul();
            $calculatedCost = 0;
            $column = \JR::i32($current->geographicMapCellPosition->getColumn_0() - 1);
            for (; ($column < \JR::i32($current->geographicMapCellPosition->getColumn_0() + 2)); $column = \JR::i32($column + 1)) {
                $row = \JR::i32($current->geographicMapCellPosition->getRow_0() - 1);
                for (; ($row < \JR::i32($current->geographicMapCellPosition->getRow_0() + 2)); $row = \JR::i32($row + 1)) {
                    if (((((($column > 0) && ($row > 0)) && ($column < $allBinaryTiledLayer->getColumns_0())) && ($row < $allBinaryTiledLayer->getRows_0())) && $geographicMapInterface->isOnMap_1($basicGeographicMapCellPositionFactory->getAt_2($column, $row)))) {
                        $neighbor = $this->costArray->a[$column]->a[$row];
                        if ($this->closedSet->contains_1($neighbor)) {
                            continue;
                        }
                        $neighborInfo = $neighbor->pathFindingNodeCostInfoP;
                        $calculatedCost = \JR::ladd(\JR::ladd($neighborInfo->costToEndP, $neighborInfo->costFromStartP), $current->pathFindingNodeCostInfoP->totalCostP);
                        if ((($calculatedCost < $neighborInfo->totalCostP) || (!$this->openPriorityQueue->contains_1($neighbor)))) {
                            $neighborInfo->totalCostP = $calculatedCost;
                            $neighbor->parent = $current;
                            if ((!$this->openPriorityQueue->contains_1($neighbor))) {
                                if ($geographicMapInterface->isOfFourDirections_2($current->geographicMapCellPosition, $neighbor->geographicMapCellPosition)) {
                                    $this->openPriorityQueue->add_1($neighbor);
                                }
                            }
                        }
                    }
                }
            }
        } while ((!$this->openPriorityQueue->isEmpty_0()));
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function findPathStart_3(dynamic $start, dynamic $target, dynamic $multipassState): void {
        $this->openPriorityQueue->clear_0();
        $this->closedSet->clear_0();
        $discoveryCalculation = 0;
        $node = \JR::nul();
        $targetColumn = $target->getColumn_0();
        $targetRow = $target->getRow_0();
        $sizeX = \JR::alen($this->costArray);
        $sizeY = \JR::alen($this->costArray->a[0]);
        $column = 0;
        for (; ($column < $sizeX); $column = \JR::i32($column + 1)) {
            $row = 0;
            for (; ($row < $sizeY); $row = \JR::i32($row + 1)) {
                $discoveryCalculation = \JR::ladd($this->mathUtil->abs_1(\JR::i32($column - $targetColumn)), $this->mathUtil->abs_1(\JR::i32($row - $targetRow)));
                $node = $this->costArray->a[$column]->a[$row];
                $node->pathFindingNodeCostInfoP->totalCostP = 0;
                $node->pathFindingNodeCostInfoP->costToEndP = $discoveryCalculation;
            }
        }
        $startNode = $this->costArray->a[$start->getColumn_0()]->a[$start->getRow_0()];
        $this->openPriorityQueue->add_1($startNode);
        $multipassState->step = \JR::i32($multipassState->step + 1);
    }
    public function findPathEnd_3(dynamic $start, dynamic $target, dynamic $multipassState): dynamic {
        $geographicMapInterface = $this->geographicMapInterface;
        $basicGeographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory_0();
        $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $targetNode = $this->costArray->a[$target->getColumn_0()]->a[$target->getRow_0()];
        $current = \JR::nul();
        $total = 0;
        do {
            $current = $this->openPriorityQueue->poll_0();
            $this->closedSet->add_1($current);
            if ($current->equals_1($targetNode)) {
                return $this->extractPath_2($start, $current);
            }
            $neighbor = \JR::nul();
            $neighborInfo = \JR::nul();
            $calculatedCost = 0;
            $column = \JR::i32($current->geographicMapCellPosition->getColumn_0() - 1);
            for (; ($column < \JR::i32($current->geographicMapCellPosition->getColumn_0() + 2)); $column = \JR::i32($column + 1)) {
                $row = \JR::i32($current->geographicMapCellPosition->getRow_0() - 1);
                for (; ($row < \JR::i32($current->geographicMapCellPosition->getRow_0() + 2)); $row = \JR::i32($row + 1)) {
                    if (((((($column > 0) && ($row > 0)) && ($column < $allBinaryTiledLayer->getColumns_0())) && ($row < $allBinaryTiledLayer->getRows_0())) && $geographicMapInterface->isOnMap_1($basicGeographicMapCellPositionFactory->getAt_2($column, $row)))) {
                        $neighbor = $this->costArray->a[$column]->a[$row];
                        if ($this->closedSet->contains_1($neighbor)) {
                            continue;
                        }
                        $neighborInfo = $neighbor->pathFindingNodeCostInfoP;
                        $calculatedCost = \JR::ladd(\JR::ladd($neighborInfo->costToEndP, $neighborInfo->costFromStartP), $current->pathFindingNodeCostInfoP->totalCostP);
                        if ((($calculatedCost < $neighborInfo->totalCostP) || (!$this->openPriorityQueue->contains_1($neighbor)))) {
                            $neighborInfo->totalCostP = $calculatedCost;
                            $neighbor->parent = $current;
                            if ((!$this->openPriorityQueue->contains_1($neighbor))) {
                                if ($geographicMapInterface->isOfFourDirections_2($current->geographicMapCellPosition, $neighbor->geographicMapCellPosition)) {
                                    $this->openPriorityQueue->add_1($neighbor);
                                }
                            }
                        }
                    }
                }
            }
            $total = \JR::i32($total + 1);
            if (($total > 10)) {
                return $this->basicArrayListUtil->getImmutableInstance_0();
            }
        } while ((!$this->openPriorityQueue->isEmpty_0()));
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function extractPath_2(dynamic $start, dynamic $current): dynamic {
        $path = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        while ((!\JR::same($current->parent, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            $path->add_1($current->geographicMapCellPosition);
            $current = $current->parent;
        }
        $path->add_1($start);
        $this->basicArrayListUtil->reverse_1($path);
        return $path;
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFinder(): void {
    \org\allbinary\media\graphics\geography\pathfinding\PathFinder::jclinit();
}

