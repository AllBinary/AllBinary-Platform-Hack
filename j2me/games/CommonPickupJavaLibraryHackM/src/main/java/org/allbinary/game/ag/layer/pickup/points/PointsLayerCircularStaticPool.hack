// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\points;

class PointsLayerCircularStaticPool extends \org\allbinary\layer\AllBinaryLayerCircularPool {
    public static bool $jci_PointsLayerCircularStaticPool = false;

    public static function jclinit(): void {
        if (self::$jci_PointsLayerCircularStaticPool) {
            return;
        }
        self::$jci_PointsLayerCircularStaticPool = true;
    }

    public function initFields_PointsLayerCircularStaticPool(): this {
        return $this;
    }
    public function jinit_PointsLayerCircularStaticPool_2(dynamic $allbinaryLayerFactoryInterface, int $total): this {
        $this->jinit_AllBinaryLayerCircularPool_0();
        $this->initFields_PointsLayerCircularStaticPool();
        parent::initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total);
        return $this;
    }
    public function visit_1(dynamic $sourceLayerInterface): void {
        $pointsLayer = $this->getNextInstance_0();
        $scoreableInterface = $sourceLayerInterface;
        $pointsLayer->visit_1($scoreableInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_PointsLayerCircularStaticPool(): void {
    \org\allbinary\game\ag\layer\pickup\points\PointsLayerCircularStaticPool::jclinit();
}

