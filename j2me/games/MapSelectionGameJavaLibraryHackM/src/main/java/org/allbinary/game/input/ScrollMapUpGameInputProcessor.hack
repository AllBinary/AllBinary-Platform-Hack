// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class ScrollMapUpGameInputProcessor extends \org\allbinary\game\input\ScrollMapGameInputProcessor {
    public static bool $jci_ScrollMapUpGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollMapUpGameInputProcessor) {
            return;
        }
        self::$jci_ScrollMapUpGameInputProcessor = true;
    }

    public function initFields_ScrollMapUpGameInputProcessor(): this {
        return $this;
    }
    public function jinit_ScrollMapUpGameInputProcessor_1(dynamic $scrollMapPlayerGameInput): this {
        $this->jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput);
        $this->initFields_ScrollMapUpGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->scrollMapPlayerGameInput->up_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollMapUpGameInputProcessor(): void {
    \org\allbinary\game\input\ScrollMapUpGameInputProcessor::jclinit();
}

