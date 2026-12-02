// Generated Code Do Not Modify
namespace org\allbinary\game\tick;

class TickableLayerProcessor extends \org\allbinary\layer\LayerProcessor {
    public static bool $jci_TickableLayerProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_TickableLayerProcessor) {
            return;
        }
        self::$jci_TickableLayerProcessor = true;
    }

    public function initFields_TickableLayerProcessor(): this {
        return $this;
    }
    public function jinit_TickableLayerProcessor_0(): this {
        $this->jinit_LayerProcessor_1((new \org\allbinary\game\tick\TickableLayerManager())->jinit_TickableLayerManager_0());
        $this->initFields_TickableLayerProcessor();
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
function jclinit_TickableLayerProcessor(): void {
    \org\allbinary\game\tick\TickableLayerProcessor::jclinit();
}

