// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class PathFindingInfo extends \java\lang\Object_ implements \org\allbinary\media\graphics\geography\pathfinding\PathFindingInfoInterface {
    public dynamic $pathFinder = null;
    public dynamic $startPathFindingNodeList = null;
    public dynamic $endPathFindingNodeList = null;
    public dynamic $pathFindingNodeCostInfoFactoryInterface = null;
    public static bool $jci_PathFindingInfo = false;
    public static dynamic $NULL_PATH_FINDING_INFO = null;

    public static function jclinit(): void {
        if (self::$jci_PathFindingInfo) {
            return;
        }
        self::$jci_PathFindingInfo = true;
        self::$NULL_PATH_FINDING_INFO = (new \org\allbinary\media\graphics\geography\pathfinding\PathFindingInfo())->jinit_PathFindingInfo_3(\org\allbinary\media\graphics\geography\pathfinding\PathFindingNodeCostInfoFactoryBase::$NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0(), \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0());
    }

    public function initFields_PathFindingInfo(): this {
        $this->pathFinder = \org\allbinary\media\graphics\geography\pathfinding\GeographicPathFinderBase::$NULL_GEOGRAPHIC_PATH_FINDER_BASE;
        return $this;
    }
    public function jinit_PathFindingInfo_3(dynamic $pathFindingNodeCostInfoFactoryInterface, dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList): this {
        $this->jinit_Object_0();
        $this->initFields_PathFindingInfo();
        $this->pathFindingNodeCostInfoFactoryInterface = $pathFindingNodeCostInfoFactoryInterface;
        $this->startPathFindingNodeList = $startPathFindingNodeList;
        $this->endPathFindingNodeList = $endPathFindingNodeList;
        return $this;
    }
    public function getStartPathFindingNodeList_0(): dynamic {
        return $this->startPathFindingNodeList;
    }
    public function getEndPathFindingNodeList_0(): dynamic {
        return $this->endPathFindingNodeList;
    }
    public function getPathFinder_0(): dynamic {
        return $this->pathFinder;
    }
    public function addStartPathFindingNode_1(dynamic $startPathFindingNode): void {
        $this->startPathFindingNodeList->add_1($startPathFindingNode);
    }
    public function addEndPathFindingNode_1(dynamic $endPathFindingNode): void {
        $this->endPathFindingNodeList->add_1($endPathFindingNode);
    }
    public function setPathFinder_1(dynamic $pathFinder): void {
        $this->pathFinder = $pathFinder;
    }
    public function getPathFindingNodeCostInfoFactoryInterface_0(): dynamic {
        return $this->pathFindingNodeCostInfoFactoryInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFindingInfo(): void {
    \org\allbinary\media\graphics\geography\pathfinding\PathFindingInfo::jclinit();
}

