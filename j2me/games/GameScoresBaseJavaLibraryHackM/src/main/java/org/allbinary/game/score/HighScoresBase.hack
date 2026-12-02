// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoresBase extends \java\lang\Object_ implements \org\allbinary\game\score\HighScoresFactoryInterface {
    public dynamic $commonStrings = null;
    public static bool $jci_HighScoresBase = false;

    public static function jclinit(): void {
        if (self::$jci_HighScoresBase) {
            return;
        }
        self::$jci_HighScoresBase = true;
    }

    public function initFields_HighScoresBase(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_HighScoresBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HighScoresBase();
        return $this;
    }
    public function fetchHighScores_2(dynamic $gameInfo, dynamic $highScoresResultsListener): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function fetchHighScoresPreload_3(dynamic $gameInfo, dynamic $highScoresResultsListener, bool $preload): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function createHighScoresHelper_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoresBase(): void {
    \org\allbinary\game\score\HighScoresBase::jclinit();
}

