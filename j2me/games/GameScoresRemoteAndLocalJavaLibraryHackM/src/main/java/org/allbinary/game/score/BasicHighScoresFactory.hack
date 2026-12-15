// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class BasicHighScoresFactory extends \org\allbinary\game\score\HighScoresBase {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $softwareInformation = null;
    public dynamic $highScoresArray = null;
    public dynamic $TOP = null;
    public dynamic $SCORES = null;
    public dynamic $PERSONAL_HIGH_SCORES = null;
    public dynamic $WORLD_TOP_SCORES = null;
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
        $this->highScoresArray = \JR::newArray(2, null);
        $this->TOP = 'Top';
        $this->SCORES = 'Scores';
        $this->PERSONAL_HIGH_SCORES = 'Personal Top Scores';
        $this->WORLD_TOP_SCORES = 'World Top Scores';
        $this->FETCH = 'fetchHighScores';
        return $this;
    }
    public function jinit_BasicHighScoresFactory_2(dynamic $abeClientInformation, dynamic $softwareInformation): this {
        $this->jinit_HighScoresBase_0();
        $this->initFields_BasicHighScoresFactory();
        $this->abeClientInformation = $abeClientInformation;
        $this->softwareInformation = $softwareInformation;
        return $this;
    }
    public function fetchHighScores_2(dynamic $gameInfo, dynamic $highScoresResultsListener): void {
        $this->logUtil->putF_3('Getting Remote/Local HighScores', $this, $this->FETCH);
        $this->fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, true);
    }
    public function fetchHighScoresPreload_3(dynamic $gameInfo, dynamic $highScoresResultsListener, bool $preload): void {
        \org\allbinary\thread\SecondaryThreadPool::getInstance_0()->runTask_1((new \org\allbinary\game\score\BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1())->jinit_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1_4($gameInfo, $preload, $highScoresResultsListener, $this));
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

class BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 extends \org\allbinary\thread\ARunnable {
    public dynamic $gameInfo = null;
    public bool $preload = false;
    public dynamic $highScoresResultsListener = null;
    public dynamic $jouter = null;
    public static bool $jci_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 = false;

    public static function jclinit(): void {
        if (self::$jci_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1) {
            return;
        }
        self::$jci_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 = true;
    }

    public function initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1(): this {
        return $this;
    }
        public function jinit_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1_4(dynamic $gameInfo, bool $preload, dynamic $highScoresResultsListener, dynamic $jouter): this {
            $this->jinit_ARunnable_0();
            $this->initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1();
            $this->gameInfo = $gameInfo;
            $this->preload = $preload;
            $this->highScoresResultsListener = $highScoresResultsListener;
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            try {
                $logUtil->putF_3($this->jouter->commonStrings->START, $this, $this->jouter->FETCH);
                $this->jouter->highScoresArray->a[0] = \org\allbinary\game\score\RecordStoreHighScores::getInstance_6($this->jouter->abeClientInformation, $this->gameInfo, $this->jouter->TOP, $this->jouter->PERSONAL_HIGH_SCORES, $this->jouter->SCORES, (new \org\allbinary\game\score\ScoreComparator())->jinit_ScoreComparator_1(true));
                $gameType = $this->gameInfo->getGameType_0();
                $gameTypeFactory = \org\allbinary\game\GameTypeFactory::getInstance_0();
                $gameInfo2 = $this->gameInfo;
                if (((\JR::same($gameType, $gameTypeFactory->SINGLE_PLAYER)) || (\JR::same($gameType, $gameTypeFactory->BOT)))) {
                    $gameInfo2 = \org\allbinary\game\BasicHighScoresGameInfoFactory::getInstance_0()->SINGLE_PLAYER_SERVER;
                } else if ((\JR::same($gameType, $gameTypeFactory->MULTI_PLAYER))) {
                    $gameInfo2 = \org\allbinary\game\BasicHighScoresGameInfoFactory::getInstance_0()->MULTI_PLAYER_SERVER;
                }
                $this->jouter->highScoresArray->a[1] = \org\allbinary\game\score\remote\RemoteHighScores::getInstancePreload_7($this->jouter->abeClientInformation, $this->jouter->softwareInformation, $gameInfo2, $this->jouter->WORLD_TOP_SCORES, $this->jouter->SCORES, \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE, $this->preload);
                $logUtil->putF_3($this->jouter->commonStrings->END, $this, $this->jouter->FETCH);
                \org\allbinary\game\score\LastFetchHighScoresFactory::getInstance_0()->highScoresArray = $this->jouter->highScoresArray;
                $this->highScoresResultsListener->setHighScoresArray_1($this->jouter->highScoresArray);
            } catch (\Throwable $jxN71474) {
                $jcN71474 = \JR::caught($jxN71474);
                if (($jcN71474 is \java\lang\Exception)) {
                    $e = $jcN71474;
                $logUtil->put_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->FETCH, $e);
                } else {
                    throw $jxN71474;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_BasicHighScoresFactory(): void {
    \org\allbinary\game\score\BasicHighScoresFactory::jclinit();
    \org\allbinary\game\score\BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1::jclinit();
}

