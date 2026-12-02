// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class ScrollMapRightGameInputProcessor extends \org\allbinary\game\input\ScrollMapGameInputProcessor {
    public static bool $jci_ScrollMapRightGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollMapRightGameInputProcessor) {
            return;
        }
        self::$jci_ScrollMapRightGameInputProcessor = true;
    }

    public function initFields_ScrollMapRightGameInputProcessor(): this {
        return $this;
    }
    public function jinit_ScrollMapRightGameInputProcessor_1(dynamic $scrollMapPlayerGameInput): this {
        $this->jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput);
        $this->initFields_ScrollMapRightGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->scrollMapPlayerGameInput->right_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollMapRightGameInputProcessor(): void {
    \org\allbinary\game\input\ScrollMapRightGameInputProcessor::jclinit();
}

