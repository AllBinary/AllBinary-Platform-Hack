// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoresCanvasInputProcessor extends \org\allbinary\game\input\PlayerGameInput {
    public dynamic $highScoresCanvas = null;
    public static bool $jci_HighScoresCanvasInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_HighScoresCanvasInputProcessor) {
            return;
        }
        self::$jci_HighScoresCanvasInputProcessor = true;
    }

    public function initFields_HighScoresCanvasInputProcessor(): this {
        return $this;
    }
    public function jinit_HighScoresCanvasInputProcessor_1(dynamic $highScoresCanvas): this {
        $this->jinit_PlayerGameInput_3((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), -1);
        $this->initFields_HighScoresCanvasInputProcessor();
        $this->highScoresCanvas = $highScoresCanvas;
        return $this;
    }
    public function open_0(): void {
    }
    public function close_0(): void {
    }
    public function onPressGameKeyEvent_1(dynamic $gameKeyEvent): void {
        parent::onPressGameKeyEvent_1($gameKeyEvent);
        $this->update_0();
    }
    public function onDownGameKeyEvent_1(dynamic $gameKeyEvent): void {
        parent::onDownGameKeyEvent_1($gameKeyEvent);
        $this->update_0();
    }
    public function onUpGameKeyEvent_1(dynamic $gameKeyEvent): void {
        parent::onUpGameKeyEvent_1($gameKeyEvent);
        $this->update_0();
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function getHighScoresCanvas_0(): dynamic {
        return $this->highScoresCanvas;
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoresCanvasInputProcessor(): void {
    \org\allbinary\game\score\HighScoresCanvasInputProcessor::jclinit();
}

