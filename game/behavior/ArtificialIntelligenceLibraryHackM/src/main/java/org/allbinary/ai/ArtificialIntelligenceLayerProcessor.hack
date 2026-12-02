// Generated Code Do Not Modify
namespace org\allbinary\ai;

class ArtificialIntelligenceLayerProcessor extends \org\allbinary\layer\LayerProcessor {
    public static bool $jci_ArtificialIntelligenceLayerProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ArtificialIntelligenceLayerProcessor) {
            return;
        }
        self::$jci_ArtificialIntelligenceLayerProcessor = true;
    }

    public function initFields_ArtificialIntelligenceLayerProcessor(): this {
        return $this;
    }
    public function jinit_ArtificialIntelligenceLayerProcessor_0(): this {
        $this->jinit_LayerProcessor_1((new \org\allbinary\ai\ArtificialIntelligenceLayerManager())->jinit_ArtificialIntelligenceLayerManager_0());
        $this->initFields_ArtificialIntelligenceLayerProcessor();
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
function jclinit_ArtificialIntelligenceLayerProcessor(): void {
    \org\allbinary\ai\ArtificialIntelligenceLayerProcessor::jclinit();
}

