// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class ScrollMapGameInputProcessor extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $scrollMapPlayerGameInput = null;
    public static bool $jci_ScrollMapGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollMapGameInputProcessor) {
            return;
        }
        self::$jci_ScrollMapGameInputProcessor = true;
    }

    public function initFields_ScrollMapGameInputProcessor(): this {
        return $this;
    }
    public function jinit_ScrollMapGameInputProcessor_1(dynamic $scrollMapPlayerGameInput): this {
        $this->jinit_GameInputProcessor_0();
        $this->initFields_ScrollMapGameInputProcessor();
        $this->scrollMapPlayerGameInput = $scrollMapPlayerGameInput;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollMapGameInputProcessor(): void {
    \org\allbinary\game\input\ScrollMapGameInputProcessor::jclinit();
}

