// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\inventory\item\downloads;

class DownloadItemsEntity extends \org\allbinary\logic\communication\sql\AbSqlBean implements \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityInterface {
    public dynamic $logUtil = null;
    public dynamic $basicItemData = null;
    public dynamic $tableName = null;
    public static bool $jci_DownloadItemsEntity = false;

    public static function jclinit(): void {
        if (self::$jci_DownloadItemsEntity) {
            return;
        }
        self::$jci_DownloadItemsEntity = true;
    }

    public function initFields_DownloadItemsEntity(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        $this->tableName = 'downloaditems';
        return $this;
    }
    public function jinit_DownloadItemsEntity_0(): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\InventoryDbInitInfo())->jinit_InventoryDbInitInfo_0());
        $this->initFields_DownloadItemsEntity();
        $this->setTableName_1($this->tableName);
        return $this;
    }
    public function insert_1(dynamic $values): void {
        try {
            parent::insert_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->INSERT);
            }
        } catch (\Throwable $jxN73491) {
            $jcN73491 = \JR::caught($jxN73491);
            if (($jcN73491 is \java\lang\Exception)) {
                $e = $jcN73491;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->INSERT, $e);
            }
            } else {
                throw $jxN73491;
            }
        }
    }
    public function delete_1(dynamic $value): void {
        try {
            parent::deleteWhere_2(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$ID, $value);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->commonStrings->delete);
            }
        } catch (\Throwable $jxN73849) {
            $jcN73849 = \JR::caught($jxN73849);
            if (($jcN73849 is \java\lang\Exception)) {
                $e = $jcN73849;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->delete, $e);
            }
            } else {
                throw $jxN73849;
            }
        }
    }
    public function update_1(dynamic $updatedValues): void {
        parent::updateWhere_3(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$ID, $updatedValues->get_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$ID), $updatedValues);
    }
    public function getForItem_1(dynamic $id): dynamic {
        $returnVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $keysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $keysAndValues->put_2($this->basicItemData->ID, $id);
        $vector = parent::getRows_1($keysAndValues);
        $size = $vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $hashMap = $vector->get_1($index);
            $returnVector->add_1((new \org\allbinary\business\user\commerce\inventory\item\download\DownloadableItem())->jinit_DownloadableItem_1($hashMap));
        }
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
            $this->logUtil->putF_3(('Found: ' . ($size)), $this, 'getForItem');
        }
        return $returnVector;
    }
    public function getForItem_2(dynamic $id, dynamic $downloadItemId): dynamic {
        $returnVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $keysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $keysAndValues->put_2($this->basicItemData->ID, $id);
        $keysAndValues->put_2(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$ID, $downloadItemId);
        $vector = parent::getRows_1($keysAndValues);
        $size = $vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $hashMap = $vector->get_1($index);
            $returnVector->add_1((new \org\allbinary\business\user\commerce\inventory\item\download\DownloadableItem())->jinit_DownloadableItem_1($hashMap));
        }
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
            $this->logUtil->putF_3(('Found: ' . ($size)), $this, 'getForItem');
        }
        return $returnVector;
    }
    public function createTableStatement_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->CREATE_TABLE)->append_1($this->tableName)->append_1($this->sqlStrings->START)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$ID)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->basicItemData->ID)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$SPECIAL_NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$VERSION)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$CHANGES)->append_1($this->sqlTypeStrings->BLOB_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$SYSTEM)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$PLATFORM)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$LICENSE_FILE)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$FILE)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$SIZE)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$VALID_TIME)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$RETRIES)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->sqlStrings->PRIMARY_KEY)->append_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$ID)->append_1($this->sqlStrings->END);
        return $stringBuffer->toString_0();
    }
    public function createTable_0(): dynamic {
        return parent::createTable_1($this->createTableStatement_0());
    }
    public function dropTable_0(): dynamic {
        return parent::dropTable_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadItemsEntity(): void {
    \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntity::jclinit();
}

