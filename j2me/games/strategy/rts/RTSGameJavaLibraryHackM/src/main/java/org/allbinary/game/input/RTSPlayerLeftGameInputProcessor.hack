// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class RTSPlayerLeftGameInputProcessor extends \org\allbinary\game\input\RTSPlayerGameInputProcessor {
    public static bool $jci_RTSPlayerLeftGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_RTSPlayerLeftGameInputProcessor) {
            return;
        }
        self::$jci_RTSPlayerLeftGameInputProcessor = true;
    }

    public function initFields_RTSPlayerLeftGameInputProcessor(): this {
        return $this;
    }
    public function jinit_RTSPlayerLeftGameInputProcessor_1(dynamic $rtsPlayerGameInput): this {
        $this->jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput);
        $this->initFields_RTSPlayerLeftGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->rtsPlayerGameInput->left_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSPlayerLeftGameInputProcessor(): void {
    \org\allbinary\game\input\RTSPlayerLeftGameInputProcessor::jclinit();
}

