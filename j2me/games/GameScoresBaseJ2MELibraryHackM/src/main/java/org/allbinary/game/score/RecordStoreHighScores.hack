// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class RecordStoreHighScores extends \org\allbinary\game\score\HighScores {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $platformRecordIdUtil = null;
    public dynamic $tsUtil = null;
    public dynamic $RECORD_ID = null;
    public int $MAXHIGHSCORES = 0;
    public dynamic $gameInfo = null;
    public dynamic $abeClientInformation = null;
    public dynamic $recordComparatorInterface = null;
    public static bool $jci_RecordStoreHighScores = false;
    public static dynamic $hashTable = null;

    public static function jclinit(): void {
        if (self::$jci_RecordStoreHighScores) {
            return;
        }
        self::$jci_RecordStoreHighScores = true;
        self::$hashTable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
    }

    public function initFields_RecordStoreHighScores(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->platformRecordIdUtil = \org\allbinary\persistance\PlatformRecordIdUtil::getInstance_0();
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $this->RECORD_ID = '_HS';
        $this->MAXHIGHSCORES = 100;
        return $this;
    }
    public function jinit_RecordStoreHighScores_6(dynamic $abeClientInformation, dynamic $gameInfo, dynamic $name, dynamic $heading, dynamic $columnTwoHeading, dynamic $recordComparatorInterface): this {
        $this->jinit_HighScores_3($name, $heading, $columnTwoHeading);
        $this->initFields_RecordStoreHighScores();
        $this->abeClientInformation = $abeClientInformation;
        $this->gameInfo = $gameInfo;
        $this->recordComparatorInterface = $recordComparatorInterface;
        $this->load_0();
        return $this;
    }
    public static function getInstance_6(dynamic $abeClientInformation, dynamic $gameInfo, dynamic $highScoreName, dynamic $heading, dynamic $columnTwoHeading, dynamic $recordComparatorInterface): dynamic {
        $highScoresCanBeNull = self::$hashTable->get_1($highScoreName);
        if (($highScoresCanBeNull === null)) {
            $highScores = (new \org\allbinary\game\score\RecordStoreHighScores())->jinit_RecordStoreHighScores_6($abeClientInformation, $gameInfo, $highScoreName, $heading, $columnTwoHeading, $recordComparatorInterface);
            self::$hashTable->put_2($highScores->getName_0(), $highScores);
            return $highScores;
        }
        return $highScoresCanBeNull;
    }
    public function getRecordId_1(dynamic $abeClientInformation): dynamic {
        return $this->platformRecordIdUtil->getRecordId_2($abeClientInformation, (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->UNDERSCORE)->append_1($this->getName_0())->append_1($this->RECORD_ID)->toString_0());
    }
    public function addHighScore_1(dynamic $newHighScore): void {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Adding HighScore: ')->appendlong_1($newHighScore->getScore_0())->toString_0(), $this, $this->commonStrings->ADD);
            if ($this->isTooManyHighScores_0()) {
                $this->logUtil->putF_3('Removing Lowest Score', $this, $this->commonStrings->ADD);
                $this->removeLowestHighScore_0();
            }
            $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($this->abeClientInformation), true);
            $highScoreBytes = $newHighScore->getAsBytes_0();
            $recordId = $recordStore->addRecord_3($highScoreBytes, 0, \JR::alen($highScoreBytes));
            $this->load_0();
        } catch (\Throwable $jxN74212) {
            $jcN74212 = \JR::caught($jxN74212);
            if (($jcN74212 is \javax\microedition\rms\RecordStoreException)) {
                $e = $jcN74212;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->ADD, $e);
            } else if (($jcN74212 is \java\io\IOException)) {
                $e = $jcN74212;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->ADD, $e);
            } else if (($jcN74212 is \java\lang\Exception)) {
                $e = $jcN74212;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->ADD, $e);
            } else {
                throw $jxN74212;
            }
        } finally {
            try {
                if (($recordStore !== null)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3('Closing RecordStore', $this, $this->commonStrings->ADD);
                    $recordStore->closeRecordStore_0();
                }
            } catch (\Throwable $jxN74220) {
                $jcN74220 = \JR::caught($jxN74220);
                if (($jcN74220 is \javax\microedition\rms\RecordStoreException)) {
                    $e = $jcN74220;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->ADD, $e);
                } else {
                    throw $jxN74220;
                }
            }
        }
    }
    public function removeLowestHighScore_0(): void {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($this->abeClientInformation), true);
            $recordEnum = $recordStore->enumerateRecords_3(\org\allbinary\game\configuration\persistance\NullRecordFilter::$NULL_RECORD_FILTER, \org\allbinary\game\configuration\persistance\NullRecordComparator::$NULL_RECORD_COMPARATOR, true);
            $scoreComparator = ($this->recordComparatorInterface);
            $bestHighScore = (new \org\allbinary\game\score\HighScore())->jinit_HighScore_4(-1, 'none', \org\allbinary\game\GameInfo::$NONE, $scoreComparator->getBestScore_0());
            $recordAsBytes = \JR::nul();
            $byteArrayInputStream = \JR::nul();
            $inputStream = \JR::nul();
            while ($recordEnum->hasNextElement_0()) {
                $id = $recordEnum->nextRecordId_0();
                $recordAsBytes = $this->tsUtil->getRecord_2($recordStore, $id);
                if (($recordAsBytes !== null)) {
                    $byteArrayInputStream = (new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1($recordAsBytes);
                    $inputStream = (new \java\io\DataInputStream())->jinit_DataInputStream_1($byteArrayInputStream);
                    $name = $inputStream->readUTF_0();
                    $nextScore = $inputStream->readLong_0();
                    $nextCurrentHighScore = (new \org\allbinary\game\score\HighScore())->jinit_HighScore_4($id, $name, \org\allbinary\game\GameInfo::$NONE, $nextScore);
                    if (($this->recordComparatorInterface->compare_2($nextCurrentHighScore->getAsBytes_0(), $bestHighScore->getAsBytes_0()) == \javax\microedition\rms\RecordComparator_jstatics::$FOLLOWS)) {
                        $bestHighScore = $nextCurrentHighScore;
                    }
                }
            }
            if (($bestHighScore->getId_0() != -1)) {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Removing Lowest HighScore: ')->appendlong_1($bestHighScore->getScore_0())->toString_0(), $this, $this->commonStrings->LOAD);
                $recordStore->deleteRecord_1($bestHighScore->getId_0());
            }
        } catch (\Throwable $jxN75295) {
            $jcN75295 = \JR::caught($jxN75295);
            if (($jcN75295 is \javax\microedition\rms\RecordStoreException)) {
                $e = $jcN75295;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'removeLowestHighScore', $e);
            } else if (($jcN75295 is \java\lang\Exception)) {
                $e = $jcN75295;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'removeLowestHighScore', $e);
            } else {
                throw $jxN75295;
            }
        } finally {
            try {
                if (($recordStore !== null)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3('Closing RecordStore', $this, 'removeLowestHighScore');
                    $recordStore->closeRecordStore_0();
                }
            } catch (\Throwable $jxN75303) {
                $jcN75303 = \JR::caught($jxN75303);
                if (($jcN75303 is \javax\microedition\rms\RecordStoreException)) {
                    $e = $jcN75303;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'removeLowestHighScore', $e);
                } else {
                    throw $jxN75303;
                }
            }
        }
    }
    public function load_0(): void {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($this->abeClientInformation), true);
            $this->setList_1((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0());
            $recordEnum = $recordStore->enumerateRecords_3(\org\allbinary\game\configuration\persistance\NullRecordFilter::$NULL_RECORD_FILTER, \org\allbinary\game\configuration\persistance\NullRecordComparator::$NULL_RECORD_COMPARATOR, true);
            $recordAsBytes = \JR::nul();
            $byteArrayInputStream = \JR::nul();
            $inputStream = \JR::nul();
            while ($recordEnum->hasNextElement_0()) {
                $id = $recordEnum->nextRecordId_0();
                $recordAsBytes = $this->tsUtil->getRecord_2($recordStore, $id);
                if (($recordAsBytes !== null)) {
                    $byteArrayInputStream = (new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1($recordAsBytes);
                    $inputStream = (new \java\io\DataInputStream())->jinit_DataInputStream_1($byteArrayInputStream);
                    try {
                        $name = $inputStream->readUTF_0();
                        $score = $inputStream->readLong_0();
                        $newHighScore = (new \org\allbinary\game\score\HighScore())->jinit_HighScore_4($id, $name, \org\allbinary\game\GameInfo::$NONE, $score);
                        $list = $this->getList_0();
                        $size = $list->size_0();
                        $lastIndex = $size;
                        $index = 0;
                        for (; ($index < $size); $index = \JR::i32($index + 1)) {
                            $highScore = $list->objectArray->a[$index];
                            if (($this->recordComparatorInterface->compare_2($newHighScore->getAsBytes_0(), $highScore->getAsBytes_0()) == \javax\microedition\rms\RecordComparator_jstatics::$PRECEDES)) {
                                $lastIndex = $index;
                                break;
                            }
                        }
                        $list->addAt_2($lastIndex, $newHighScore);
                    } catch (\Throwable $jxN77578) {
                        $jcN77578 = \JR::caught($jxN77578);
                        if (($jcN77578 is \java\io\EOFException)) {
                            $e = $jcN77578;
                        $this->logUtil->put_4('EOF', $this, $this->commonStrings->LOAD, $e);
                        throw \JR::t($e);
                        } else {
                            throw $jxN77578;
                        }
                    }
                }
            }
        } catch (\Throwable $jxN76859) {
            $jcN76859 = \JR::caught($jxN76859);
            if (($jcN76859 is \javax\microedition\rms\RecordStoreNotFoundException)) {
                $e = $jcN76859;
            $this->logUtil->put_4('No High Scores', $this, $this->commonStrings->LOAD, $e);
            } else if (($jcN76859 is \javax\microedition\rms\RecordStoreException)) {
                $e = $jcN76859;
            $this->logUtil->put_4($this->commonStrings->UNKNOWN, $this, $this->commonStrings->LOAD, $e);
            } else if (($jcN76859 is \java\io\IOException)) {
                $e = $jcN76859;
            $this->logUtil->put_4($this->commonStrings->UNKNOWN, $this, $this->commonStrings->LOAD, $e);
            } else if (($jcN76859 is \java\lang\Exception)) {
                $e = $jcN76859;
            $this->logUtil->put_4($this->commonStrings->UNKNOWN, $this, $this->commonStrings->LOAD, $e);
            } else {
                throw $jxN76859;
            }
        } finally {
            try {
                if (($recordStore !== null)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3('Closing RecordStore', $this, $this->commonStrings->LOAD);
                    $recordStore->closeRecordStore_0();
                }
            } catch (\Throwable $jxN76867) {
                $jcN76867 = \JR::caught($jxN76867);
                if (($jcN76867 is \javax\microedition\rms\RecordStoreException)) {
                    $e = $jcN76867;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->LOAD, $e);
                } else {
                    throw $jxN76867;
                }
            }
        }
    }
    public function isTooManyHighScores_0(): bool {
        if ((($this->getList_0() !== null) && ($this->getList_0()->size_0() < $this->MAXHIGHSCORES))) {
            return false;
        } else {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('HighScores RecordStore Max Reached: ')->appendint_1($this->MAXHIGHSCORES)->toString_0(), $this, 'isTooManyHighScores');
            return true;
        }
    }
    public function isBestScore_1(dynamic $newHighScore): bool {
        try {
            if ((!$this->isTooManyHighScores_0())) {
                $this->logUtil->putF_3('Slot Available for a High Score', $this, 'isBestScore');
                return true;
            } else {
                $list = $this->getList_0();
                $size = $list->size_0();
                $index = 0;
                for (; ($index < $size); $index = \JR::i32($index + 1)) {
                    $highScore = $list->objectArray->a[$index];
                    if (($this->recordComparatorInterface->compare_2($newHighScore->getAsBytes_0(), $highScore->getAsBytes_0()) == \javax\microedition\rms\RecordComparator_jstatics::$FOLLOWS)) {
                        $this->logUtil->putF_3('Obtained a High Score', $this, 'isBestScore');
                        return true;
                    }
                }
            }
            $this->logUtil->putF_3('Not a High Score', $this, 'isBestScore');
            return false;
        } catch (\Throwable $jxN78988) {
            $jcN78988 = \JR::caught($jxN78988);
            if (($jcN78988 is \java\lang\Exception)) {
                $e = $jcN78988;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->ADD, $e);
            throw \JR::t($e);
            } else {
                throw $jxN78988;
            }
        }
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(parent::toString_0());
        $list = $this->getList_0();
        $size = $list->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $highScore = $list->objectArray->a[$index];
            $stringBuffer->append_1($highScore->getScoreString_0());
            $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->COMMA_SEP);
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RecordStoreHighScores(): void {
    \org\allbinary\game\score\RecordStoreHighScores::jclinit();
}

