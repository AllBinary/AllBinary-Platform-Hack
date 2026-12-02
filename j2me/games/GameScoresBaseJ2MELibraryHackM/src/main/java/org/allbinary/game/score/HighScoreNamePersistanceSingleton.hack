// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoreNamePersistanceSingleton extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $tsUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $platformRecordIdUtil = null;
    public dynamic $RECORD_ID = null;
    public dynamic $name = null;
    public dynamic $nameBasicArrayList = null;
    public static bool $jci_HighScoreNamePersistanceSingleton = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_HighScoreNamePersistanceSingleton) {
            return;
        }
        self::$jci_HighScoreNamePersistanceSingleton = true;
        self::$SINGLETON = (new \org\allbinary\game\score\HighScoreNamePersistanceSingleton())->jinit_HighScoreNamePersistanceSingleton_0();
    }

    public function initFields_HighScoreNamePersistanceSingleton(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->platformRecordIdUtil = \org\allbinary\persistance\PlatformRecordIdUtil::getInstance_0();
        $this->RECORD_ID = '_SN';
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->nameBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_HighScoreNamePersistanceSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HighScoreNamePersistanceSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function clear_0(): void {
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function deleteAll_2(dynamic $abeClientInformation, dynamic $gameInfo): void {
        $size = $this->nameBasicArrayList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $integer = $this->nameBasicArrayList->objectArray->a[$index];
            $this->delete_3($abeClientInformation, $gameInfo, \JN::intValue_0($integer));
        }
        $this->clear_0();
    }
    public function getRecordId_1(dynamic $abeClientInformation): dynamic {
        return $this->platformRecordIdUtil->getRecordId_2($abeClientInformation, $this->RECORD_ID);
    }
    public function delete_3(dynamic $abeClientInformation, dynamic $gameInfo, int $deleteId): void {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Deleting: ')->appendint_1($deleteId)->toString_0(), $this, $this->commonStrings->delete);
            $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($abeClientInformation), true);
            $recordStore->deleteRecord_1($deleteId);
        } catch (\Throwable $jxN73248) {
            $jcN73248 = \JR::caught($jxN73248);
            if (($jcN73248 is \java\lang\Exception)) {
                $e = $jcN73248;
            throw \JR::t($e);
            } else {
                throw $jxN73248;
            }
        } finally {
            if (($recordStore !== null)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3('Closing RecordStore', $this, $this->commonStrings->delete);
                $recordStore->closeRecordStore_0();
            }
        }
    }
    public function getIds_0(): dynamic {
        return $this->nameBasicArrayList;
    }
    public function load_2(dynamic $abeClientInformation, dynamic $gameInfo): dynamic {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            if ((\JR::same($this->name, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING))) {
                $LOADING_ID = 'Loading id: ';
                $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($abeClientInformation), true);
                $recordEnum = $recordStore->enumerateRecords_3(\org\allbinary\game\configuration\persistance\NullRecordFilter::$NULL_RECORD_FILTER, \org\allbinary\game\configuration\persistance\NullRecordComparator::$NULL_RECORD_COMPARATOR, true);
                $smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
                $recordAsBytes = \JR::nul();
                $byteArrayInputStream = \JR::nul();
                $inputStream = \JR::nul();
                while ($recordEnum->hasNextElement_0()) {
                    $id = $recordEnum->nextRecordId_0();
                    $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($LOADING_ID)->appendint_1($id)->toString_0(), $this, $this->commonStrings->LOAD);
                    $recordAsBytes = $this->tsUtil->getRecord_2($recordStore, $id);
                    $byteArrayInputStream = (new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1($recordAsBytes);
                    $inputStream = (new \java\io\DataInputStream())->jinit_DataInputStream_1($byteArrayInputStream);
                    while (($inputStream->available_0() > 0)) {
                        $this->name = $inputStream->readUTF_0();
                    }
                    $this->nameBasicArrayList->add_1($smallIntegerSingletonFactory->getAt_1($id));
                }
            }
        } catch (\Throwable $jxN73797) {
            $jcN73797 = \JR::caught($jxN73797);
            if (($jcN73797 is \java\lang\Exception)) {
                $e = $jcN73797;
            $this->save_3($abeClientInformation, $gameInfo, $this->name);
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonStrings->EXCEPTION_LABEL)->append_1(\org\allbinary\logic\java\exception\ExceptionUtil::getInstance_0()->getStackTrace_1($e))->toString_0(), $this, $this->commonStrings->LOAD);
            } else {
                throw $jxN73797;
            }
        } finally {
            try {
                if (($recordStore !== null)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3('Closing RecordStore', $this, $this->commonStrings->LOAD);
                    $recordStore->closeRecordStore_0();
                }
            } catch (\Throwable $jxN73805) {
                $jcN73805 = \JR::caught($jxN73805);
                if (($jcN73805 is \javax\microedition\rms\RecordStoreException)) {
                    $e = $jcN73805;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->LOAD, $e);
                } else {
                    throw $jxN73805;
                }
            }
        }
        return $this->name;
    }
    public function save_3(dynamic $abeClientInformation, dynamic $gameInfo, dynamic $name): void {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Saving: ')->append_1($name)->toString_0(), $this, $this->commonStrings->SAVE);
            $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($abeClientInformation), true);
            $byteArrayOutputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            $outputStream = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($byteArrayOutputStream);
            $outputStream->writeUTF_1($name);
            $savedGameBytes = $byteArrayOutputStream->toByteArray_0();
            $recordStore->addRecord_3($savedGameBytes, 0, \JR::alen($savedGameBytes));
            $this->name = $name;
        } catch (\Throwable $jxN75207) {
            $jcN75207 = \JR::caught($jxN75207);
            if (($jcN75207 is \java\lang\Exception)) {
                $e = $jcN75207;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->SAVE, $e);
            } else {
                throw $jxN75207;
            }
        } finally {
            try {
                if (($recordStore !== null)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3('Closing RecordStore', $this, $this->commonStrings->SAVE);
                    $recordStore->closeRecordStore_0();
                }
            } catch (\Throwable $jxN75215) {
                $jcN75215 = \JR::caught($jxN75215);
                if (($jcN75215 is \javax\microedition\rms\RecordStoreException)) {
                    $e = $jcN75215;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->SAVE, $e);
                } else {
                    throw $jxN75215;
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoreNamePersistanceSingleton(): void {
    \org\allbinary\game\score\HighScoreNamePersistanceSingleton::jclinit();
}

