// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class LastFetchHighScoresFactory extends \java\lang\Object_ {
    public dynamic $highScoresArray = null;
    public static bool $jci_LastFetchHighScoresFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LastFetchHighScoresFactory) {
            return;
        }
        self::$jci_LastFetchHighScoresFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_LastFetchHighScoresFactory(): this {
        $this->highScoresArray = \org\allbinary\game\score\NoHighScoresFactory::getInstance_0()->NO_HIGH_SCORES;
        return $this;
    }

    public function jinit_LastFetchHighScoresFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LastFetchHighScoresFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\score\LastFetchHighScoresFactory())->jinit_LastFetchHighScoresFactory_0();
        }
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LastFetchHighScoresFactory(): void {
    \org\allbinary\game\score\LastFetchHighScoresFactory::jclinit();
}

