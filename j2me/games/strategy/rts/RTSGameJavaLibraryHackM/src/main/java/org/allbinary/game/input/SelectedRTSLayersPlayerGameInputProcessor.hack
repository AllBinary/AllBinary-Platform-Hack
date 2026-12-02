// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class SelectedRTSLayersPlayerGameInputProcessor extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $selectedRTSLayersPlayerGameInput = null;
    public static bool $jci_SelectedRTSLayersPlayerGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SelectedRTSLayersPlayerGameInputProcessor) {
            return;
        }
        self::$jci_SelectedRTSLayersPlayerGameInputProcessor = true;
    }

    public function initFields_SelectedRTSLayersPlayerGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SelectedRTSLayersPlayerGameInputProcessor_1(dynamic $selectedRTSLayersPlayerGameInput): this {
        $this->jinit_GameInputProcessor_0();
        $this->initFields_SelectedRTSLayersPlayerGameInputProcessor();
        $this->selectedRTSLayersPlayerGameInput = $selectedRTSLayersPlayerGameInput;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectedRTSLayersPlayerGameInputProcessor(): void {
    \org\allbinary\game\input\SelectedRTSLayersPlayerGameInputProcessor::jclinit();
}

