// Generated Code Do Not Modify
namespace org\allbinary\ai;

class OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer extends \org\allbinary\layer\LayerProcessor {
    public static bool $jci_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = false;

    public static function jclinit(): void {
        if (self::$jci_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer) {
            return;
        }
        self::$jci_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = true;
    }

    public function initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer(): this {
        return $this;
    }
    public function jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0(): this {
        $this->jinit_LayerProcessor_1((new \org\allbinary\ai\OptimizedArtificialIntelligenceLayerManager())->jinit_OptimizedArtificialIntelligenceLayerManager_0());
        $this->initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer();
        return $this;
    }
    public function processAt_3(dynamic $allBinaryLayerManager, dynamic $layerInterface, int $index): void {
        $artificialIntelligenceCompositeInterface = $layerInterface;
        $artificialIntelligenceCompositeInterface->getArtificialIntelligenceInterface_0()->processAI_1($allBinaryLayerManager);
    }
    public function isProcessorLayer_1(dynamic $layerInterface): bool {
        if ($layerInterface->implmentsArtificialIntelligenceCompositeInterface_0()) {
            return true;
        } else {
            return false;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer(): void {
    \org\allbinary\ai\OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::jclinit();
}

