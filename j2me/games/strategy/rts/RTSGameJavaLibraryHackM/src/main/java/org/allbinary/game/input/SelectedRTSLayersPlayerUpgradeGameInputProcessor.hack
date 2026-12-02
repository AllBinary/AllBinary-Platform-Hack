// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class SelectedRTSLayersPlayerUpgradeGameInputProcessor extends \org\allbinary\game\input\SelectedRTSLayersPlayerGameInputProcessor {
    public static bool $jci_SelectedRTSLayersPlayerUpgradeGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SelectedRTSLayersPlayerUpgradeGameInputProcessor) {
            return;
        }
        self::$jci_SelectedRTSLayersPlayerUpgradeGameInputProcessor = true;
    }

    public function initFields_SelectedRTSLayersPlayerUpgradeGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1(dynamic $selectedRTSLayersPlayerGameInput): this {
        $this->jinit_SelectedRTSLayersPlayerGameInputProcessor_1($selectedRTSLayersPlayerGameInput);
        $this->initFields_SelectedRTSLayersPlayerUpgradeGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->selectedRTSLayersPlayerGameInput->upgrade_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor(): void {
    \org\allbinary\game\input\SelectedRTSLayersPlayerUpgradeGameInputProcessor::jclinit();
}

