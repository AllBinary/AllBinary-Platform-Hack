// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class RTSPlayerRightGameInputProcessor extends \org\allbinary\game\input\RTSPlayerGameInputProcessor {
    public static bool $jci_RTSPlayerRightGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_RTSPlayerRightGameInputProcessor) {
            return;
        }
        self::$jci_RTSPlayerRightGameInputProcessor = true;
    }

    public function initFields_RTSPlayerRightGameInputProcessor(): this {
        return $this;
    }
    public function jinit_RTSPlayerRightGameInputProcessor_1(dynamic $rtsPlayerGameInput): this {
        $this->jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput);
        $this->initFields_RTSPlayerRightGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->rtsPlayerGameInput->right_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSPlayerRightGameInputProcessor(): void {
    \org\allbinary\game\input\RTSPlayerRightGameInputProcessor::jclinit();
}

