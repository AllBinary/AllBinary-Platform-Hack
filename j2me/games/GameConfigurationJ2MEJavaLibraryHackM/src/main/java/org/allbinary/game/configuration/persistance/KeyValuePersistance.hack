// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\persistance;

class KeyValuePersistance extends \org\allbinary\game\configuration\persistance\BasicPersitance {
    public dynamic $tsUtil = null;
    public static bool $jci_KeyValuePersistance = false;

    public static function jclinit(): void {
        if (self::$jci_KeyValuePersistance) {
            return;
        }
        self::$jci_KeyValuePersistance = true;
    }

    public function initFields_KeyValuePersistance(): this {
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        return $this;
    }
    public function jinit_KeyValuePersistance_1(dynamic $recordId): this {
        $this->jinit_BasicPersitance_1($recordId);
        $this->initFields_KeyValuePersistance();
        return $this;
    }
    public function loadAll_1(dynamic $abeClientInformation): void {
        $this->loadAllSize_2($abeClientInformation, 1);
    }
    public function loadAllSize_2(dynamic $abeClientInformation, int $size): void {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($abeClientInformation), true);
            $recordEnum = $recordStore->enumerateRecords_3(\org\allbinary\game\configuration\persistance\NullRecordFilter::$NULL_RECORD_FILTER, \org\allbinary\game\configuration\persistance\NullRecordComparator::$NULL_RECORD_COMPARATOR, true);
            $hashtable = \JR::nul();
            $name = \JR::nul();
            $value = \JR::nul();
            $smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $recordAsBytes = \JR::nul();
            $byteArrayInputStream = \JR::nul();
            $inputStream = \JR::nul();
            while ($recordEnum->hasNextElement_0()) {
                $id = $recordEnum->nextRecordId_0();
                $stringBuffer->delete_2(0, $stringBuffer->length_0());
                $this->logUtil->putF_3($stringBuffer->append_1($this->persistanceStrings->LOADING_ID)->appendint_1($id)->toString_0(), $this, $this->persistanceStrings->LOAD_ALL);
                $recordAsBytes = $this->tsUtil->getRecord_2($recordStore, $id);
                if (($recordAsBytes !== null)) {
                    $byteArrayInputStream = (new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1($recordAsBytes);
                    $inputStream = (new \java\io\DataInputStream())->jinit_DataInputStream_1($byteArrayInputStream);
                    $hashtable = (new \org\allbinary\util\ABHashtable())->jinit_ABHashtable_0();
                    $index = 0;
                    for (; ($index < $size); $index = \JR::i32($index + 1)) {
                        $name = $inputStream->readUTF_0();
                        $inputStream->readUTF_0();
                        $value = $inputStream->readUTF_0();
                        $hashtable->put_2($name, $value);
                    }
                    $this->valueList->add_1($hashtable);
                    $this->idList->add_1($smallIntegerSingletonFactory->getAt_1($id));
                }
            }
        } catch (\Throwable $jxN71862) {
            $jcN71862 = \JR::caught($jxN71862);
            if (($jcN71862 is \java\lang\Exception)) {
                $e = $jcN71862;
            throw \JR::t($e);
            } else {
                throw $jxN71862;
            }
        } finally {
            if (($recordStore !== null)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->persistanceStrings->CLOSING_RECORDSTORE, $this, $this->persistanceStrings->LOAD_ALL);
                $recordStore->closeRecordStore_0();
            }
        }
    }
    public function save_2(dynamic $abeClientInformation, dynamic $hashtable): void {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->persistanceStrings->SAVING)->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($hashtable))->toString_0(), $this, $this->commonStrings->SAVE);
            $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($abeClientInformation), true);
            $byteArrayOutputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            $outputStream = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($byteArrayOutputStream);
            $value = \JR::nul();
            $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
            $objectArray = \org\allbinary\util\HashtableUtil::getInstance_0()->getKeysAsArray_1($hashtable);
            $anyType = \JR::nul();
            $size = \JR::alen($objectArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $outputStream->writeUTF_1($objectArray->a[$index]);
                $outputStream->writeUTF_1($commonSeps->EQUALS);
                $anyType = $objectArray->a[$index];
                $value = $hashtable->get_1($anyType);
                $outputStream->writeUTF_1($value);
            }
            $tsUtil = \org\allbinary\TsUtil::getInstance_0();
            $savedGameBytes = $tsUtil->getByteArray_1($byteArrayOutputStream->toString_0());
            $recordStore->addRecord_3($savedGameBytes, 0, \JR::alen($savedGameBytes));
        } catch (\Throwable $jxN73308) {
            $jcN73308 = \JR::caught($jxN73308);
            if (($jcN73308 is \java\lang\Exception)) {
                $e = $jcN73308;
            throw \JR::t($e);
            } else {
                throw $jxN73308;
            }
        } finally {
            if (($recordStore !== null)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->persistanceStrings->CLOSING_RECORDSTORE, $this, $this->commonStrings->SAVE);
                $recordStore->closeRecordStore_0();
            }
        }
    }
    public function get_1(int $index): dynamic {
        $hashtable = $this->valueList->objectArray->a[$index];
        return $hashtable;
    }
}

<<__DynamicallyCallable>>
function jclinit_KeyValuePersistance(): void {
    \org\allbinary\game\configuration\persistance\KeyValuePersistance::jclinit();
}

