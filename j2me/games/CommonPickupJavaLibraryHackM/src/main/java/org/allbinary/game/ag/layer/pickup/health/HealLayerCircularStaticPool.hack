// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\health;

class HealLayerCircularStaticPool extends \org\allbinary\layer\AllBinaryLayerCircularPool {
    public static bool $jci_HealLayerCircularStaticPool = false;

    public static function jclinit(): void {
        if (self::$jci_HealLayerCircularStaticPool) {
            return;
        }
        self::$jci_HealLayerCircularStaticPool = true;
    }

    public function initFields_HealLayerCircularStaticPool(): this {
        return $this;
    }
    public function jinit_HealLayerCircularStaticPool_2(dynamic $allbinaryLayerFactoryInterface, int $total): this {
        $this->jinit_AllBinaryLayerCircularPool_0();
        $this->initFields_HealLayerCircularStaticPool();
        parent::initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total);
        return $this;
    }
    public function visit_1(dynamic $sourceLayerInterface): void {
        $healLayer = $this->getNextInstance_0();
        $healthInterfaceCompositeInterface = $sourceLayerInterface;
        $healthInterface = $healthInterfaceCompositeInterface->getHealthInterface_0();
        $healLayer->visit_1($healthInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_HealLayerCircularStaticPool(): void {
    \org\allbinary\game\ag\layer\pickup\health\HealLayerCircularStaticPool::jclinit();
}

