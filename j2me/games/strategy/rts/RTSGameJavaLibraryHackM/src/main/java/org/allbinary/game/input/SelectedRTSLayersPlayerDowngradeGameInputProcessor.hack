// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class SelectedRTSLayersPlayerDowngradeGameInputProcessor extends \org\allbinary\game\input\SelectedRTSLayersPlayerGameInputProcessor {
    public static bool $jci_SelectedRTSLayersPlayerDowngradeGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SelectedRTSLayersPlayerDowngradeGameInputProcessor) {
            return;
        }
        self::$jci_SelectedRTSLayersPlayerDowngradeGameInputProcessor = true;
    }

    public function initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(dynamic $selectedRTSLayersPlayerGameInput): this {
        $this->jinit_SelectedRTSLayersPlayerGameInputProcessor_1($selectedRTSLayersPlayerGameInput);
        $this->initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->selectedRTSLayersPlayerGameInput->downgrade_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor(): void {
    \org\allbinary\game\input\SelectedRTSLayersPlayerDowngradeGameInputProcessor::jclinit();
}

