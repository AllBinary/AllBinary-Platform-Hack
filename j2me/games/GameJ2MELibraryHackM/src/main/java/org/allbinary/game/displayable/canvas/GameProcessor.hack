// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GameProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $gameCanvas = null;
    public static bool $jci_GameProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_GameProcessor) {
            return;
        }
        self::$jci_GameProcessor = true;
    }

    public function initFields_GameProcessor(): this {
        return $this;
    }
    public function jinit_GameProcessor_1(dynamic $gameCanvas): this {
        $this->jinit_Processor_0();
        $this->initFields_GameProcessor();
        $this->gameCanvas = $gameCanvas;
        return $this;
    }
    public function process_0(): void {
        $this->gameCanvas->processPlayingGame_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameProcessor(): void {
    \org\allbinary\game\displayable\canvas\GameProcessor::jclinit();
}

