// Generated Code Do Not Modify
namespace org\allbinary\game\media\graphics\geography\map\racetrack;

class PathFinderGraphHackVisitor extends \org\allbinary\game\media\graphics\geography\map\racetrack\BasePathFinderGraphVisitor {
    public static bool $jci_PathFinderGraphHackVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_PathFinderGraphHackVisitor) {
            return;
        }
        self::$jci_PathFinderGraphHackVisitor = true;
    }

    public function initFields_PathFinderGraphHackVisitor(): this {
        return $this;
    }
    public function jinit_PathFinderGraphHackVisitor_4(dynamic $geographicMapInterface, int $edgeMinimum, int $minPathWeight, int $maxPathWeight): this {
        $this->jinit_BasePathFinderGraphVisitor_4($geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight);
        $this->initFields_PathFinderGraphHackVisitor();
        return $this;
    }
    public function visit_3_Any_BasicArrayList_BasicArrayList(dynamic $graph, dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList): void {
        $this->fixStart_2($graph, $startPathFindingNodeList);
        $this->fixEnd_2($graph, $endPathFindingNodeList);
        $this->fixOverPassEdges_1($graph);
    }
    public function fixStart_2(dynamic $graph, dynamic $startPathFindingNodeList): void {
    }
    public function fixEnd_2(dynamic $graph, dynamic $endPathFindingNodeList): void {
    }
    public function fixOverPassEdges_1(dynamic $graph): void {
    }
    public function fixPath_3(dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList, dynamic $pathList): void {
    }
    public function removeOverPassEdges_1(dynamic $pathList): void {
    }
    public function isValid_1_Any(dynamic $graphPath): bool {
        return false;
    }
    public function visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(dynamic $a1, dynamic $a2, dynamic $a3): void {
        (new \ReflectionMethod(parent::class, 'visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList'))->invoke($this, $a1, $a2, $a3);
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
    public function isValid_1_GraphPath(dynamic $a1): bool {
        return \JR::dyn((new \ReflectionMethod(parent::class, 'isValid_1_GraphPath'))->invoke($this, $a1));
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

