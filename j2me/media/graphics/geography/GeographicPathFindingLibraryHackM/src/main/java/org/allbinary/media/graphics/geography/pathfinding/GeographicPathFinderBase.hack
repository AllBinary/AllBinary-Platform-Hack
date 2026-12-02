// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class GeographicPathFinderBase extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public static bool $jci_GeographicPathFinderBase = false;
    public static dynamic $NULL_GEOGRAPHIC_PATH_FINDER_BASE = null;

    public static function jclinit(): void {
        if (self::$jci_GeographicPathFinderBase) {
            return;
        }
        self::$jci_GeographicPathFinderBase = true;
        self::$NULL_GEOGRAPHIC_PATH_FINDER_BASE = (new \org\allbinary\media\graphics\geography\pathfinding\GeographicPathFinderBase())->jinit_GeographicPathFinderBase_0();
    }

    public function initFields_GeographicPathFinderBase(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_GeographicPathFinderBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GeographicPathFinderBase();
        return $this;
    }
    public function searchTotalPath_3(dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList, int $totalPaths): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function searchTotalPathN_4(dynamic $startPathFindingNodeList, dynamic $endPathFindingNodeList, int $totalPaths, dynamic $multipassState): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicPathFinderBase(): void {
    \org\allbinary\media\graphics\geography\pathfinding\GeographicPathFinderBase::jclinit();
}

