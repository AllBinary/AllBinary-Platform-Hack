// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoresCanvasChangeLevelInputProcessorFactory extends \java\lang\Object_ implements \org\allbinary\game\score\HighScoresCanvasInputProcessorFactoryInterface {
    public static bool $jci_HighScoresCanvasChangeLevelInputProcessorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_HighScoresCanvasChangeLevelInputProcessorFactory) {
            return;
        }
        self::$jci_HighScoresCanvasChangeLevelInputProcessorFactory = true;
    }

    public function initFields_HighScoresCanvasChangeLevelInputProcessorFactory(): this {
        return $this;
    }

    public function jinit_HighScoresCanvasChangeLevelInputProcessorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HighScoresCanvasChangeLevelInputProcessorFactory();
        return $this;
    }
    public function getInstance_1(dynamic $highScoresCanvas): dynamic {
        return (new \org\allbinary\game\score\HighScoresCanvasLevelChangeInputProcessor())->jinit_HighScoresCanvasLevelChangeInputProcessor_1($highScoresCanvas);
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoresCanvasChangeLevelInputProcessorFactory(): void {
    \org\allbinary\game\score\HighScoresCanvasChangeLevelInputProcessorFactory::jclinit();
}

