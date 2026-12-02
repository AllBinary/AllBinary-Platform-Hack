// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class NoHighScoresFactory extends \org\allbinary\game\score\HighScoresBase {
    public dynamic $logUtil = null;
    public dynamic $NO_HIGH_SCORES = null;
    public static bool $jci_NoHighScoresFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoHighScoresFactory) {
            return;
        }
        self::$jci_NoHighScoresFactory = true;
        self::$instance = (new \org\allbinary\game\score\NoHighScoresFactory())->jinit_NoHighScoresFactory_0();
    }

    public function initFields_NoHighScoresFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->NO_HIGH_SCORES = \JR::newArray(0, null);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_NoHighScoresFactory_0(): this {
        $this->jinit_HighScoresBase_0();
        $this->initFields_NoHighScoresFactory();
        return $this;
    }
    public function fetchHighScores_2(dynamic $gameInfo, dynamic $highScoresResultsListener): void {
        $this->logUtil->putF_3('Getting No HighScores', $this, 'fetchHighScores');
        $highScoresResultsListener->setHighScoresArray_1($this->NO_HIGH_SCORES);
    }
    public function createHighScoresHelper_0(): dynamic {
        return (new \org\allbinary\game\score\HighScoresHelperBase())->jinit_HighScoresHelperBase_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_NoHighScoresFactory(): void {
    \org\allbinary\game\score\NoHighScoresFactory::jclinit();
}

