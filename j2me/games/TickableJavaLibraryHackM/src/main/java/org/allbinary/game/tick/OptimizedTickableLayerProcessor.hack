// Generated Code Do Not Modify
namespace org\allbinary\game\tick;

class OptimizedTickableLayerProcessor extends \org\allbinary\layer\LayerProcessor {
    public static bool $jci_OptimizedTickableLayerProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_OptimizedTickableLayerProcessor) {
            return;
        }
        self::$jci_OptimizedTickableLayerProcessor = true;
    }

    public function initFields_OptimizedTickableLayerProcessor(): this {
        return $this;
    }
    public function jinit_OptimizedTickableLayerProcessor_0(): this {
        $this->jinit_LayerProcessor_1((new \org\allbinary\game\tick\OptimizedTickableLayerManager())->jinit_OptimizedTickableLayerManager_0());
        $this->initFields_OptimizedTickableLayerProcessor();
        return $this;
    }
    public function processAt_3(dynamic $allBinaryLayerManager, dynamic $layerInterface, int $index): void {
        $tickableInterface = $layerInterface;
        $tickableInterface->processTick_1($allBinaryLayerManager);
    }
    public function isProcessorLayer_1(dynamic $layerInterface): bool {
        if ($layerInterface->implmentsTickableInterface_0()) {
            return true;
        } else {
            return false;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OptimizedTickableLayerProcessor(): void {
    \org\allbinary\game\tick\OptimizedTickableLayerProcessor::jclinit();
}

