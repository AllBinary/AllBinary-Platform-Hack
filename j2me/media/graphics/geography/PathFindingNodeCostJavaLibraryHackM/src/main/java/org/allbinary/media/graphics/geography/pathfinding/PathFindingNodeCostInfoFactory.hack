// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class PathFindingNodeCostInfoFactory extends \org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCostInfoFactoryBase {
    public dynamic $pathFindingNodeCostInfoAdjacencyList = null;
    public static bool $jci_PathFindingNodeCostInfoFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PathFindingNodeCostInfoFactory) {
            return;
        }
        self::$jci_PathFindingNodeCostInfoFactory = true;
    }

    public function initFields_PathFindingNodeCostInfoFactory(): this {
        return $this;
    }
    public function jinit_PathFindingNodeCostInfoFactory_1(int $max): this {
        $this->jinit_PathFindingNodeCostInfoFactoryBase_0();
        $this->initFields_PathFindingNodeCostInfoFactory();
        $this->pathFindingNodeCostInfoAdjacencyList = \JR::newArray2($max, $max, null);
        return $this;
    }
    public function create_5(dynamic $geographicMapInterface, dynamic $goingToGeographicMapCellPosition, dynamic $geographicMapCellPosition, int $costFromStart, int $costToEnd): void {
        $this->getInstance_4($goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd);
    }
    public function getInstance_4(dynamic $goingToGeographicMapCellPosition, dynamic $geographicMapCellPosition, int $costFromStart, int $costToEnd): dynamic {
        $pathFindingNodeCostInfo = $this->getInstance_2($goingToGeographicMapCellPosition, $geographicMapCellPosition);
        if (($pathFindingNodeCostInfo === null)) {
            $pathFindingNodeCostInfo = (new \org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCostInfo())->jinit_PathFindingNodeCostInfo_2($costFromStart, $costToEnd);
            $pathFindingNodeCostInfo->setCalculatedTotalCost_0();
            $this->pathFindingNodeCostInfoAdjacencyList->a[$geographicMapCellPosition->getId_0()]->a[$goingToGeographicMapCellPosition->getId_0()] = $pathFindingNodeCostInfo;
        } else {
            $pathFindingNodeCostInfo->setCostFromStart_1($costFromStart);
            $pathFindingNodeCostInfo->setCostToEnd_1($costToEnd);
            $pathFindingNodeCostInfo->setCalculatedTotalCost_0();
        }
        return $pathFindingNodeCostInfo;
    }
    public function getInstance_2(dynamic $goingToFromGeographicMapCellPosition, dynamic $geographicMapCellPosition): dynamic {
        return $this->pathFindingNodeCostInfoAdjacencyList->a[$geographicMapCellPosition->getId_0()]->a[$goingToFromGeographicMapCellPosition->getId_0()];
    }
    public function getTotalCost_3(dynamic $geographicMapInterface, dynamic $comingFromGeographicMapCellPosition, dynamic $geographicMapCellPosition): int {
        return $this->getInstance_2($comingFromGeographicMapCellPosition, $geographicMapCellPosition)->totalCostP;
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFindingNodeCostInfoFactory(): void {
    \org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCostInfoFactory::jclinit();
}

