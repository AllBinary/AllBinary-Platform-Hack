// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\persistance;

class BasicPersitance extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $persistanceStrings = null;
    public dynamic $platformRecordIdUtil = null;
    public dynamic $recordId = null;
    public dynamic $valueList = null;
    public dynamic $idList = null;
    public static bool $jci_BasicPersitance = false;

    public static function jclinit(): void {
        if (self::$jci_BasicPersitance) {
            return;
        }
        self::$jci_BasicPersitance = true;
    }

    public function initFields_BasicPersitance(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->persistanceStrings = \org\allbinary\game\configuration\persistance\PersistanceStrings::getInstance_0();
        $this->platformRecordIdUtil = \org\allbinary\persistance\PlatformRecordIdUtil::getInstance_0();
        $this->valueList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->idList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_BasicPersitance_1(dynamic $recordId): this {
        $this->jinit_Object_0();
        $this->initFields_BasicPersitance();
        $this->recordId = $recordId;
        return $this;
    }
    public function deleteRecoreStore_1(dynamic $abeClientInformation): void {
        \javax\microedition\rms\RecordStore::deleteRecordStore_1($this->getRecordId_1($abeClientInformation));
    }
    public function deleteAll_1(dynamic $abeClientInformation): void {
        $size = $this->idList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $integer = $this->idList->objectArray->a[$index];
            $this->delete_2($abeClientInformation, \JN::intValue_0($integer));
        }
        $this->clear_0();
    }
    public function delete_2(dynamic $abeClientInformation, int $deleteId): void {
        $recordStore = \org\allbinary\game\configuration\persistance\NullRecordStore::$NULL_RECORD_STORE;
        try {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->persistanceStrings->DELETING_WITH_ID)->appendint_1($deleteId)->toString_0(), $this, $this->commonStrings->delete);
            $recordStore = \javax\microedition\rms\RecordStore::openRecordStore_2($this->getRecordId_1($abeClientInformation), true);
            $recordStore->deleteRecord_1($deleteId);
        } catch (\Throwable $jxN69826) {
            $jcN69826 = \JR::caught($jxN69826);
            if (($jcN69826 is \java\lang\Exception)) {
                $e = $jcN69826;
            throw \JR::t($e);
            } else {
                throw $jxN69826;
            }
        } finally {
            if (($recordStore !== null)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->persistanceStrings->CLOSING_RECORDSTORE, $this, $this->commonStrings->delete);
                $recordStore->closeRecordStore_0();
            }
        }
    }
    public function getRecordId_1(dynamic $abeClientInformation): dynamic {
        return $this->platformRecordIdUtil->getRecordId_2($abeClientInformation, $this->recordId);
    }
    public function getList_0(): dynamic {
        return $this->valueList;
    }
    public function getIds_0(): dynamic {
        return $this->idList;
    }
    public function clear_0(): void {
        $this->valueList->clear_0();
        $this->idList->clear_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicPersitance(): void {
    \org\allbinary\game\configuration\persistance\BasicPersitance::jclinit();
}

