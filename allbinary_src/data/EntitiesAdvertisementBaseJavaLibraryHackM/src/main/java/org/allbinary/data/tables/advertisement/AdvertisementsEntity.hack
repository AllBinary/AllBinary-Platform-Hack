// Generated Code Do Not Modify
namespace org\allbinary\data\tables\advertisement;

class AdvertisementsEntity extends \org\allbinary\logic\communication\sql\AbSqlBean implements \org\allbinary\data\tables\advertisement\AdvertisementsEntityInterface {
    public dynamic $logUtil = null;
    public dynamic $tableName = null;
    public dynamic $_INDEX = null;
    public static bool $jci_AdvertisementsEntity = false;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementsEntity) {
            return;
        }
        self::$jci_AdvertisementsEntity = true;
    }

    public function initFields_AdvertisementsEntity(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->tableName = 'advertisements';
        $this->_INDEX = '_index';
        return $this;
    }
    public function jinit_AdvertisementsEntity_0(): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0());
        $this->initFields_AdvertisementsEntity();
        $this->setTableName_1($this->tableName);
        return $this;
    }
    public function delete_1(dynamic $value): void {
        try {
            parent::deleteWhere_2(\org\allbinary\business\entry\EntryData::getInstance_0()->ID, $value);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->commonStrings->delete);
            }
        } catch (\Throwable $jxN73469) {
            $jcN73469 = \JR::caught($jxN73469);
            if (($jcN73469 is \java\lang\Exception)) {
                $e = $jcN73469;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->delete, $e);
            }
            } else {
                throw $jxN73469;
            }
        }
    }
    public function get_1(dynamic $storeName): dynamic {
        $keysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $keysAndValues->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $storeName);
        $hashMapVector = parent::getRows_1($keysAndValues);
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $size = $hashMapVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $hashMap = $hashMapVector->get_1($index);
        }
        return $vector;
    }
    public function get_2(dynamic $storeName, dynamic $advertismentName): dynamic {
        $keysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $keysAndValues->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $storeName);
        $keysAndValues->put_2(\org\allbinary\business\advertisement\AdvertisementData::getInstance_0()->NAME, $advertismentName);
        $hashMap = parent::getRow_1($keysAndValues);
        return null;
    }
    public function createTableStatement_0(): dynamic {
        $advertisementData = \org\allbinary\business\advertisement\AdvertisementData::getInstance_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->CREATE_TABLE);
        $stringBuffer->append_1($this->getTableName_0())->append_1($this->sqlStrings->START)->append_1($advertisementData->NAME)->append_1($this->_INDEX)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($advertisementData->NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1($advertisementData->DESCRIPTION)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\DynamicObjectData::$NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->sqlStrings->PRIMARY_KEY)->append_1($advertisementData->NAME)->append_1($this->sqlStrings->END);
        return $stringBuffer->toString_0();
    }
    public function createTable_0(): dynamic {
        $returnStr = parent::createTable_1($this->createTableStatement_0());
        return $returnStr;
    }
    public function update_1(dynamic $updatedValues): void {
        parent::updateWhere_3(\org\allbinary\business\entry\EntryData::getInstance_0()->ID, $updatedValues->get_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ID), $updatedValues);
    }
    public function dropTable_0(): dynamic {
        return parent::dropTable_0();
    }
    public function insert_1(dynamic $values): void {
        parent::insert_1($values);
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementsEntity(): void {
    \org\allbinary\data\tables\advertisement\AdvertisementsEntity::jclinit();
}

