// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class PathFindingNodeCostInfoFactory extends \org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCostInfoFactoryBase {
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
        return $this;
    }
    public function create_5(dynamic $geographicMapInterface, dynamic $goingToGeographicMapCellPosition, dynamic $geographicMapCellPosition, int $costFromStart, int $costToEnd): void {
    }
    public function getTotalCost_3(dynamic $geographicMapInterface, dynamic $comingFromGeographicMapCellPosition, dynamic $geographicMapCellPosition): int {
        $geographicMapCellType = $geographicMapInterface->getCellTypeAt_1($comingFromGeographicMapCellPosition);
        $geographicMapCellType2 = $geographicMapInterface->getCellTypeAt_1($geographicMapCellPosition);
        $raceTrackGeographicMapCellType = $geographicMapCellType;
        $raceTrackGeographicMapCellType2 = $geographicMapCellType2;
        return \JR::ladd($raceTrackGeographicMapCellType->getTravelCost_0(), $raceTrackGeographicMapCellType2->getTravelCost_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFindingNodeCostInfoFactory(): void {
    \org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCostInfoFactory::jclinit();
}

