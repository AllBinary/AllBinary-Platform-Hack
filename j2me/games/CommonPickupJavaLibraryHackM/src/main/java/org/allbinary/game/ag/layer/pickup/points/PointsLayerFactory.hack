// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\points;

class PointsLayerFactory extends \java\lang\Object_ implements \org\allbinary\layer\AllBinaryLayerFactoryInterface {
    public int $points = 0;
    public static bool $jci_PointsLayerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PointsLayerFactory) {
            return;
        }
        self::$jci_PointsLayerFactory = true;
    }

    public function initFields_PointsLayerFactory(): this {
        return $this;
    }
    public function jinit_PointsLayerFactory_1(int $points): this {
        $this->jinit_Object_0();
        $this->initFields_PointsLayerFactory();
        $this->points = $points;
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\ag\layer\pickup\points\PointsLayer())->jinit_PointsLayer_1($this->points);
    }
}

<<__DynamicallyCallable>>
function jclinit_PointsLayerFactory(): void {
    \org\allbinary\game\ag\layer\pickup\points\PointsLayerFactory::jclinit();
}

