// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class RTSPlayerGameInputProcessor extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $rtsPlayerGameInput = null;
    public static bool $jci_RTSPlayerGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_RTSPlayerGameInputProcessor) {
            return;
        }
        self::$jci_RTSPlayerGameInputProcessor = true;
    }

    public function initFields_RTSPlayerGameInputProcessor(): this {
        return $this;
    }
    public function jinit_RTSPlayerGameInputProcessor_1(dynamic $rtsPlayerGameInput): this {
        $this->jinit_GameInputProcessor_0();
        $this->initFields_RTSPlayerGameInputProcessor();
        $this->rtsPlayerGameInput = $rtsPlayerGameInput;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSPlayerGameInputProcessor(): void {
    \org\allbinary\game\input\RTSPlayerGameInputProcessor::jclinit();
}

