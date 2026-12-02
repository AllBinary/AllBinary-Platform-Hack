// Generated Code Do Not Modify
namespace org\allbinary\game\media\graphics\geography\map\racetrack;

class SimplePathFinderGraphVisitorFactory extends \org\allbinary\media\graphics\geography\pathfinding\PathFinderGraphVisitorFactoryBase {
    public int $edgeMinimum = 0;
    public int $minPathWeight = 0;
    public int $maxPathWeight = 0;
    public static bool $jci_SimplePathFinderGraphVisitorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SimplePathFinderGraphVisitorFactory) {
            return;
        }
        self::$jci_SimplePathFinderGraphVisitorFactory = true;
    }

    public function initFields_SimplePathFinderGraphVisitorFactory(): this {
        return $this;
    }
    public function jinit_SimplePathFinderGraphVisitorFactory_3(int $edgeMinimum, int $minPathWeight, int $maxPathWeight): this {
        $this->jinit_PathFinderGraphVisitorFactoryBase_0();
        $this->initFields_SimplePathFinderGraphVisitorFactory();
        $this->edgeMinimum = $edgeMinimum;
        $this->minPathWeight = $minPathWeight;
        $this->maxPathWeight = $maxPathWeight;
        return $this;
    }
    public function getInstance_1(dynamic $geographicMapInterface): dynamic {
        return (new \org\allbinary\game\media\graphics\geography\map\racetrack\BasePathFinderGraphVisitor())->jinit_BasePathFinderGraphVisitor_4($geographicMapInterface, $this->edgeMinimum, $this->minPathWeight, $this->maxPathWeight);
    }
}

<<__DynamicallyCallable>>
function jclinit_SimplePathFinderGraphVisitorFactory(): void {
    \org\allbinary\game\media\graphics\geography\map\racetrack\SimplePathFinderGraphVisitorFactory::jclinit();
}

