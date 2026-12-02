// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class PathGenerator extends \java\lang\Object_ implements \org\allbinary\media\graphics\geography\pathfinding\PathGeneratorInterface {
    public static bool $jci_PathGenerator = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_PathGenerator) {
            return;
        }
        self::$jci_PathGenerator = true;
        self::$SINGLETON = (new \org\allbinary\media\graphics\geography\pathfinding\PathGenerator())->jinit_PathGenerator_0();
    }

    public function initFields_PathGenerator(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_PathGenerator_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PathGenerator();
        return $this;
    }
    public function init_2(dynamic $geographicMapInterface, int $totalPaths): void {
    }
    public function getInstanceNoCache_3(dynamic $geographicMapInterface, dynamic $pathFindingInfo, int $totalPaths): dynamic {
        $geographicMapCellPositionBasicArrayList = $this->create_3($geographicMapInterface, $pathFindingInfo, $totalPaths);
        return $geographicMapCellPositionBasicArrayList;
    }
    public function createList_4(dynamic $geographicMapInterface, dynamic $geographicMapCellHistory, dynamic $pathFindingInfo, int $totalPaths): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function create_3(dynamic $geographicMapInterface, dynamic $pathFindingInfo, int $totalPaths): dynamic {
        $startPathFindingNodeList = $pathFindingInfo->getStartPathFindingNodeList_0();
        $endPathFindingNodeList = $pathFindingInfo->getEndPathFindingNodeList_0();
        $geographicPathFinderInterface = $pathFindingInfo->getPathFinder_0();
        $geographicMapCellPositionBasicArrayList = $geographicPathFinderInterface->searchTotalPath_3($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths);
        return $geographicMapCellPositionBasicArrayList;
    }
    public function createN_4(dynamic $geographicMapInterface, dynamic $pathFindingInfo, int $totalPaths, dynamic $multipassState): dynamic {
        $startPathFindingNodeList = $pathFindingInfo->getStartPathFindingNodeList_0();
        $endPathFindingNodeList = $pathFindingInfo->getEndPathFindingNodeList_0();
        $geographicPathFinderInterface = $pathFindingInfo->getPathFinder_0();
        $geographicMapCellPositionBasicArrayList = $geographicPathFinderInterface->searchTotalPathN_4($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths, $multipassState);
        return $geographicMapCellPositionBasicArrayList;
    }
    public function isValid_2(dynamic $pathList, dynamic $geographicMapCellHistory): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_PathGenerator(): void {
    \org\allbinary\media\graphics\geography\pathfinding\PathGenerator::jclinit();
}

