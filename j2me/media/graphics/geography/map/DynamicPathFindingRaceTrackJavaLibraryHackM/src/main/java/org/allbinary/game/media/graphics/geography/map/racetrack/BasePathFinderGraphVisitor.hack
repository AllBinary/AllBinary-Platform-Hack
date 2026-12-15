// Generated Code Do Not Modify
namespace org\allbinary\game\media\graphics\geography\map\racetrack;

class BasePathFinderGraphVisitor extends \org\allbinary\media\graphics\geography\pathfinding\PathFinderGraphVisitorBase {
    public dynamic $geographicMapInterface = null;
    public int $edgeMinimum = 0;
    public int $minPathWeight = 0;
    public int $maxPathWeight = 0;
    public static bool $jci_BasePathFinderGraphVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_BasePathFinderGraphVisitor) {
            return;
        }
        self::$jci_BasePathFinderGraphVisitor = true;
    }

    public function initFields_BasePathFinderGraphVisitor(): this {
        return $this;
    }
    public function jinit_BasePathFinderGraphVisitor_4(dynamic $geographicMapInterface, int $edgeMinimum, int $minPathWeight, int $maxPathWeight): this {
        $this->jinit_PathFinderGraphVisitorBase_0();
        $this->initFields_BasePathFinderGraphVisitor();
        $this->geographicMapInterface = $geographicMapInterface;
        $this->edgeMinimum = $edgeMinimum;
        $this->minPathWeight = $minPathWeight;
        $this->maxPathWeight = $maxPathWeight;
        return $this;
    }
    public function visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(dynamic $graph, dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList): void {
    }
    public function fixPath_3(dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList, dynamic $pathList): void {
        $index = \JR::i32($startPathFindingNodeList->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $startPathFindingNode = $startPathFindingNodeList->get_1($index);
            $pathList->remove_1($startPathFindingNode->geographicMapCellPosition);
            $pathList->addAt_2(0, $startPathFindingNode->geographicMapCellPosition);
        }
    }
    public function isValid_1_GraphPath(dynamic $graphPath): bool {
        if (((($graphPath->getEdgeList_0()->size_0() > $this->edgeMinimum) && ($graphPath->getWeight_0() < $this->maxPathWeight)) && ($graphPath->getWeight_0() > $this->minPathWeight))) {
            return true;
        } else {
            return false;
        }
    }
    public function getInvalidReason_1_GraphPath(dynamic $graphPath): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        if (($graphPath->getEdgeList_0()->size_0() < $this->edgeMinimum)) {
            $stringBuffer->append_1(('Ignoring Small: ' . ($graphPath->getEdgeList_0()->size_0())));
        }
        if (($graphPath->getWeight_0() <= $this->minPathWeight)) {
            $stringBuffer->append_1((' Low Weighted Path: ' . ($graphPath->getWeight_0())));
        }
        if (($graphPath->getWeight_0() >= $this->maxPathWeight)) {
            $stringBuffer->append_1((' To High Weighted Path: ' . ($graphPath->getWeight_0())));
        }
        return $stringBuffer->toString_0();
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
    public function getInvalidReason_1_Any(dynamic $a1): dynamic {
        return \JR::dyn((new \ReflectionMethod(parent::class, 'getInvalidReason_1_Any'))->invoke($this, $a1));
    }
    public function getInvalidReason_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'GraphPath') || $a1 === null)) {
            return $this->getInvalidReason_1_GraphPath($a1);
        }
        return $this->getInvalidReason_1_Any($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasePathFinderGraphVisitor(): void {
    \org\allbinary\game\media\graphics\geography\map\racetrack\BasePathFinderGraphVisitor::jclinit();
}

