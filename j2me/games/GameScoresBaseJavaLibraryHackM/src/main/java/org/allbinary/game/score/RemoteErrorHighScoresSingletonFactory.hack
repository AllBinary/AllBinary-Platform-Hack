// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class RemoteErrorHighScoresSingletonFactory extends \java\lang\Object_ {
    public static bool $jci_RemoteErrorHighScoresSingletonFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_RemoteErrorHighScoresSingletonFactory) {
            return;
        }
        self::$jci_RemoteErrorHighScoresSingletonFactory = true;
        self::$SINGLETON = (new \org\allbinary\game\score\HighScores())->jinit_HighScores_3(\org\allbinary\string\CommonStrings::getInstance_0()->LOADING, 'Remote High Scores Did Not Load', \org\allbinary\string\CommonStrings::getInstance_0()->PERIODS);
    }

    public function initFields_RemoteErrorHighScoresSingletonFactory(): this {
        return $this;
    }

    public function jinit_RemoteErrorHighScoresSingletonFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RemoteErrorHighScoresSingletonFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_RemoteErrorHighScoresSingletonFactory(): void {
    \org\allbinary\game\score\RemoteErrorHighScoresSingletonFactory::jclinit();
}

