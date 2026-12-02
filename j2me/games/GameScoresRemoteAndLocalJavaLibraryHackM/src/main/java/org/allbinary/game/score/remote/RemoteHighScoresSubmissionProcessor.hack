// Generated Code Do Not Modify
namespace org\allbinary\game\score\remote;

class RemoteHighScoresSubmissionProcessor extends \java\lang\Object_ implements \org\allbinary\game\score\remote\RemoteHighScoresSubmissionProcessorInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $noCrypt = null;
    public static bool $jci_RemoteHighScoresSubmissionProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_RemoteHighScoresSubmissionProcessor) {
            return;
        }
        self::$jci_RemoteHighScoresSubmissionProcessor = true;
    }

    public function initFields_RemoteHighScoresSubmissionProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->noCrypt = (new \org\allbinary\logic\system\security\crypt\jcehelper\NoCrypt())->jinit_NoCrypt_0();
        return $this;
    }
    public function jinit_RemoteHighScoresSubmissionProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RemoteHighScoresSubmissionProcessor();
        return $this;
    }
    public function process_3(dynamic $remoteHighScores, dynamic $abeClientInformation, dynamic $highScore): void {
        try {
            $this->logUtil->putF_3('Begin Remote HighScores Submission', $this, $this->commonStrings->PROCESS);
            $gameInfoData = \org\allbinary\game\GameInfoData::getInstance_0();
            $hashtable = $abeClientInformation->toHashtable_0();
            \org\allbinary\util\HashtableUtil::getInstance_0()->putAll_2($highScore->getGameInfo_0()->toHashtable_0(), $hashtable);
            $hashtable->put_2(\org\allbinary\game\score\remote\RemoteHighScoresData::getInstance_0()->CUSTOMER_USER_NAME, 'None');
            $hashtable->put_2(\org\allbinary\game\score\remote\RemoteHighScoresData::getInstance_0()->DISPLAY_NAME, $highScore->getName_0());
            $hashtable->put_2($gameInfoData->SOFTWARE_INFORMATION, \JV::toString_0($remoteHighScores->getSoftwareInformation_0()));
            $hashtable->put_2($remoteHighScores->ASCENDING, \JV::toString_0($remoteHighScores->getAscending_0()));
            $displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
            $hashtable->put_2($displayInfoSingleton->ORIENTATION, \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->toStringb_1($displayInfoSingleton->isPortrait_0()));
            $hashtable->put_2(\org\allbinary\game\score\remote\RemoteHighScoresData::getInstance_0()->GAME_CONFIGURATION, \org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->toString_0());
            $hashtable->put_2(\org\allbinary\game\score\remote\RemoteHighScoresData::getInstance_0()->SCORE, \java\lang\Long::toString_1($highScore->getScore_0()));
            if (\org\allbinary\logic\communication\xmlrpc\XmlRpcAbeClient::$isOnline) {
                $resultHashtable = (new \org\allbinary\game\score\remote\XmlRpcRemoteHighScoresClient())->jinit_XmlRpcRemoteHighScoresClient_3($abeClientInformation, 'highscoresubmissionservicessl.php', 'HighScoreSubmissionService.process')->get_2($hashtable, $this->noCrypt);
                $remoteHighScores->update_1($resultHashtable);
            }
        } catch (\Throwable $jxN71000) {
            $jcN71000 = \JR::caught($jxN71000);
            if (($jcN71000 is \java\lang\Exception)) {
                $e = $jcN71000;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            } else {
                throw $jxN71000;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_RemoteHighScoresSubmissionProcessor(): void {
    \org\allbinary\game\score\remote\RemoteHighScoresSubmissionProcessor::jclinit();
}

