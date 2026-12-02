// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class RTSPlayerFireGameInputProcessor extends \org\allbinary\game\input\RTSPlayerGameInputProcessor {
    public static bool $jci_RTSPlayerFireGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_RTSPlayerFireGameInputProcessor) {
            return;
        }
        self::$jci_RTSPlayerFireGameInputProcessor = true;
    }

    public function initFields_RTSPlayerFireGameInputProcessor(): this {
        return $this;
    }
    public function jinit_RTSPlayerFireGameInputProcessor_1(dynamic $rtsPlayerGameInput): this {
        $this->jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput);
        $this->initFields_RTSPlayerFireGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->rtsPlayerGameInput->addForRemoval_1($gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSPlayerFireGameInputProcessor(): void {
    \org\allbinary\game\input\RTSPlayerFireGameInputProcessor::jclinit();
}

