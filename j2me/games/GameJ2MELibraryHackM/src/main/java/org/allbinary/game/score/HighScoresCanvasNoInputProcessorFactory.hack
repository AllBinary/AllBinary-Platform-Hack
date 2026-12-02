// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoresCanvasNoInputProcessorFactory extends \java\lang\Object_ implements \org\allbinary\game\score\HighScoresCanvasInputProcessorFactoryInterface {
    public static bool $jci_HighScoresCanvasNoInputProcessorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_HighScoresCanvasNoInputProcessorFactory) {
            return;
        }
        self::$jci_HighScoresCanvasNoInputProcessorFactory = true;
    }

    public function initFields_HighScoresCanvasNoInputProcessorFactory(): this {
        return $this;
    }

    public function jinit_HighScoresCanvasNoInputProcessorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HighScoresCanvasNoInputProcessorFactory();
        return $this;
    }
    public function getInstance_1(dynamic $highScoresCanvas): dynamic {
        return (new \org\allbinary\game\score\HighScoresCanvasInputProcessor())->jinit_HighScoresCanvasInputProcessor_1($highScoresCanvas);
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoresCanvasNoInputProcessorFactory(): void {
    \org\allbinary\game\score\HighScoresCanvasNoInputProcessorFactory::jclinit();
}

