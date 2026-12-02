// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class BasicHighScoresFactory extends \org\allbinary\game\score\HighScoresBase {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $highScoresArray = null;
    public dynamic $TOP = null;
    public dynamic $SCORES = null;
    public dynamic $PERSONAL_HIGH_SCORES = null;
    public dynamic $FETCH = null;
    public static bool $jci_BasicHighScoresFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicHighScoresFactory) {
            return;
        }
        self::$jci_BasicHighScoresFactory = true;
    }

    public function initFields_BasicHighScoresFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->highScoresArray = \JR::newArray(1, null);
        $this->TOP = 'Top';
        $this->SCORES = 'Scores';
        $this->PERSONAL_HIGH_SCORES = 'Personal Top Scores';
        $this->FETCH = 'fetchHighScores';
        return $this;
    }
    public function jinit_BasicHighScoresFactory_2(dynamic $abeClientInformation, dynamic $softwareInformation): this {
        $this->jinit_HighScoresBase_0();
        $this->initFields_BasicHighScoresFactory();
        $this->abeClientInformation = $abeClientInformation;
        return $this;
    }
    public function fetchHighScores_2(dynamic $gameInfo, dynamic $highScoresResultsListener): void {
        $this->logUtil->putF_3('Getting Local HighScores', $this, $this->FETCH);
        $this->fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, true);
    }
    public function fetchHighScoresPreload_3(dynamic $gameInfo, dynamic $highScoresResultsListener, bool $preload): void {
        try {
            $this->highScoresArray->a[0] = \org\allbinary\game\score\RecordStoreHighScores::getInstance_6($this->abeClientInformation, $gameInfo, $this->TOP, $this->PERSONAL_HIGH_SCORES, $this->SCORES, (new \org\allbinary\game\score\ScoreComparator())->jinit_ScoreComparator_1(true));
            $highScoresResultsListener->setHighScoresArray_1($this->highScoresArray);
        } catch (\Throwable $jxN69723) {
            $jcN69723 = \JR::caught($jxN69723);
            if (($jcN69723 is \java\lang\Exception)) {
                $e = $jcN69723;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->FETCH, $e);
            } else {
                throw $jxN69723;
            }
        }
    }
    public function createHighScoresHelper_0(): dynamic {
        return (new \org\allbinary\game\score\HighScoresHelper2())->jinit_HighScoresHelper2_0();
    }
    public static function loaded_1(int $index2): bool {
        if (($index2 >= 0)) {
            return true;
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicHighScoresFactory(): void {
    \org\allbinary\game\score\BasicHighScoresFactory::jclinit();
}

