// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class EndLevelIntermissionProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $gameCanvas = null;
    public static bool $jci_EndLevelIntermissionProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_EndLevelIntermissionProcessor) {
            return;
        }
        self::$jci_EndLevelIntermissionProcessor = true;
    }

    public function initFields_EndLevelIntermissionProcessor(): this {
        return $this;
    }
    public function jinit_EndLevelIntermissionProcessor_1(dynamic $gameCanvas): this {
        $this->jinit_Processor_0();
        $this->initFields_EndLevelIntermissionProcessor();
        $this->gameCanvas = $gameCanvas;
        return $this;
    }
    public function process_0(): void {
        $this->gameCanvas->processEndLevelIntermissionGameState_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_EndLevelIntermissionProcessor(): void {
    \org\allbinary\game\displayable\canvas\EndLevelIntermissionProcessor::jclinit();
}

