// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class GameInputLayerProcessor extends \org\allbinary\layer\LayerProcessor {
    public static bool $jci_GameInputLayerProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_GameInputLayerProcessor) {
            return;
        }
        self::$jci_GameInputLayerProcessor = true;
    }

    public function initFields_GameInputLayerProcessor(): this {
        return $this;
    }
    public function jinit_GameInputLayerProcessor_0(): this {
        $this->jinit_LayerProcessor_1((new \org\allbinary\game\input\GameInputLayerManager())->jinit_GameInputLayerManager_0());
        $this->initFields_GameInputLayerProcessor();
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
function jclinit_GameInputLayerProcessor(): void {
    \org\allbinary\game\input\GameInputLayerProcessor::jclinit();
}

