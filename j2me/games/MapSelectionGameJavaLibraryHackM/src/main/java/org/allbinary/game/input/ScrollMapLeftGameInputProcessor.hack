// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class ScrollMapLeftGameInputProcessor extends \org\allbinary\game\input\ScrollMapGameInputProcessor {
    public static bool $jci_ScrollMapLeftGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollMapLeftGameInputProcessor) {
            return;
        }
        self::$jci_ScrollMapLeftGameInputProcessor = true;
    }

    public function initFields_ScrollMapLeftGameInputProcessor(): this {
        return $this;
    }
    public function jinit_ScrollMapLeftGameInputProcessor_1(dynamic $scrollMapPlayerGameInput): this {
        $this->jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput);
        $this->initFields_ScrollMapLeftGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->scrollMapPlayerGameInput->left_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollMapLeftGameInputProcessor(): void {
    \org\allbinary\game\input\ScrollMapLeftGameInputProcessor::jclinit();
}

