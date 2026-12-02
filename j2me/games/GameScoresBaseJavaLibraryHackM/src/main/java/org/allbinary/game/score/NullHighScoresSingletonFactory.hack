// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class NullHighScoresSingletonFactory extends \java\lang\Object_ {
    public static bool $jci_NullHighScoresSingletonFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NullHighScoresSingletonFactory) {
            return;
        }
        self::$jci_NullHighScoresSingletonFactory = true;
        self::$SINGLETON = (new \org\allbinary\game\score\HighScores())->jinit_HighScores_3(\org\allbinary\string\CommonStrings::getInstance_0()->LOADING, 'High Scores Not Loaded', \org\allbinary\string\CommonStrings::getInstance_0()->PERIODS);
    }

    public function initFields_NullHighScoresSingletonFactory(): this {
        return $this;
    }

    public function jinit_NullHighScoresSingletonFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullHighScoresSingletonFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullHighScoresSingletonFactory(): void {
    \org\allbinary\game\score\NullHighScoresSingletonFactory::jclinit();
}

