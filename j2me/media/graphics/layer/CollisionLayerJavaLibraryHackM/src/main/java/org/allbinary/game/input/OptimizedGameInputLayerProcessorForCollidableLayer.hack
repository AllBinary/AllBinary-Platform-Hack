// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class OptimizedGameInputLayerProcessorForCollidableLayer extends \org\allbinary\layer\LayerProcessor {
    public static bool $jci_OptimizedGameInputLayerProcessorForCollidableLayer = false;

    public static function jclinit(): void {
        if (self::$jci_OptimizedGameInputLayerProcessorForCollidableLayer) {
            return;
        }
        self::$jci_OptimizedGameInputLayerProcessorForCollidableLayer = true;
    }

    public function initFields_OptimizedGameInputLayerProcessorForCollidableLayer(): this {
        return $this;
    }
    public function jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0(): this {
        $this->jinit_LayerProcessor_1((new \org\allbinary\game\input\OptimizedGameInputLayerManager())->jinit_OptimizedGameInputLayerManager_0());
        $this->initFields_OptimizedGameInputLayerProcessorForCollidableLayer();
        return $this;
    }
    public function processAt_3(dynamic $allBinaryLayerManager, dynamic $layerInterface, int $index): void {
        $gameInputInterface = $layerInterface;
        $gameInputInterface->processInput_1($allBinaryLayerManager);
    }
    public function isProcessorLayer_1(dynamic $layerInterface): bool {
        if ($layerInterface->implmentsGameInputInterface_0()) {
            return true;
        } else {
            return false;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OptimizedGameInputLayerProcessorForCollidableLayer(): void {
    \org\allbinary\game\input\OptimizedGameInputLayerProcessorForCollidableLayer::jclinit();
}

