// Generated Code Do Not Modify
namespace org\allbinary\game\media\graphics\geography\map\racetrack;

class PathFinderGraphHackVisitorFactory extends \org\allbinary\media\graphics\geography\pathfinding\PathFinderGraphVisitorFactoryBase {
    public int $edgeMinimum = 0;
    public int $minPathWeight = 0;
    public int $maxPathWeight = 0;
    public static bool $jci_PathFinderGraphHackVisitorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PathFinderGraphHackVisitorFactory) {
            return;
        }
        self::$jci_PathFinderGraphHackVisitorFactory = true;
    }

    public function initFields_PathFinderGraphHackVisitorFactory(): this {
        return $this;
    }
    public function jinit_PathFinderGraphHackVisitorFactory_3(int $edgeMinimum, int $minPathWeight, int $maxPathWeight): this {
        $this->jinit_PathFinderGraphVisitorFactoryBase_0();
        $this->initFields_PathFinderGraphHackVisitorFactory();
        $this->edgeMinimum = $edgeMinimum;
        $this->minPathWeight = $minPathWeight;
        $this->maxPathWeight = $maxPathWeight;
        return $this;
    }
    public function getInstance_1(dynamic $geographicMapInterface): dynamic {
        return (new \org\allbinary\game\media\graphics\geography\map\racetrack\PathFinderGraphHackVisitor())->jinit_PathFinderGraphHackVisitor_4($geographicMapInterface, $this->edgeMinimum, $this->minPathWeight, $this->maxPathWeight);
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFinderGraphHackVisitorFactory(): void {
    \org\allbinary\game\media\graphics\geography\map\racetrack\PathFinderGraphHackVisitorFactory::jclinit();
}

