// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class PathFinderGraphVisitorBase extends \java\lang\Object_ {
    public static bool $jci_PathFinderGraphVisitorBase = false;

    public static function jclinit(): void {
        if (self::$jci_PathFinderGraphVisitorBase) {
            return;
        }
        self::$jci_PathFinderGraphVisitorBase = true;
    }

    public function initFields_PathFinderGraphVisitorBase(): this {
        return $this;
    }

    public function jinit_PathFinderGraphVisitorBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PathFinderGraphVisitorBase();
        return $this;
    }
    public function visit_3(dynamic $graph, dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function fixPath_3(dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList, dynamic $pathList): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isValid_1(dynamic $graphPath): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getInvalidReason_1(dynamic $graphPath): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFinderGraphVisitorBase(): void {
    \org\allbinary\media\graphics\geography\pathfinding\PathFinderGraphVisitorBase::jclinit();
}

