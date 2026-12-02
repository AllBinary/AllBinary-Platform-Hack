// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class ScrollMapDownGameInputProcessor extends \org\allbinary\game\input\ScrollMapGameInputProcessor {
    public static bool $jci_ScrollMapDownGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollMapDownGameInputProcessor) {
            return;
        }
        self::$jci_ScrollMapDownGameInputProcessor = true;
    }

    public function initFields_ScrollMapDownGameInputProcessor(): this {
        return $this;
    }
    public function jinit_ScrollMapDownGameInputProcessor_1(dynamic $scrollMapPlayerGameInput): this {
        $this->jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput);
        $this->initFields_ScrollMapDownGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->scrollMapPlayerGameInput->down_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollMapDownGameInputProcessor(): void {
    \org\allbinary\game\input\ScrollMapDownGameInputProcessor::jclinit();
}

