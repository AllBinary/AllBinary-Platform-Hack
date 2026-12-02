// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\life;

class LifeLayerCircularStaticPool extends \org\allbinary\layer\AllBinaryLayerCircularPool {
    public static bool $jci_LifeLayerCircularStaticPool = false;

    public static function jclinit(): void {
        if (self::$jci_LifeLayerCircularStaticPool) {
            return;
        }
        self::$jci_LifeLayerCircularStaticPool = true;
    }

    public function initFields_LifeLayerCircularStaticPool(): this {
        return $this;
    }
    public function jinit_LifeLayerCircularStaticPool_2(dynamic $allbinaryLayerFactoryInterface, int $total): this {
        $this->jinit_AllBinaryLayerCircularPool_0();
        $this->initFields_LifeLayerCircularStaticPool();
        parent::initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total);
        return $this;
    }
    public function visit_1(dynamic $sourceLayerInterface): void {
        $lifeLayer = $this->getNextInstance_0();
        $lifeInterfaceCompositeInterface = $sourceLayerInterface;
        $lifeInterface = $lifeInterfaceCompositeInterface->getLifeInterface_0();
        $lifeLayer->visit_1($lifeInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_LifeLayerCircularStaticPool(): void {
    \org\allbinary\game\ag\layer\pickup\life\LifeLayerCircularStaticPool::jclinit();
}

