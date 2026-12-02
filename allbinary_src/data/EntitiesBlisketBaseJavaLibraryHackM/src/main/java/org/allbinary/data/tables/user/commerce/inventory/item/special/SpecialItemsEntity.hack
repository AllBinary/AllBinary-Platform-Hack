// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\inventory\item\special;

class SpecialItemsEntity extends \org\allbinary\logic\communication\sql\AbSqlBean implements \org\allbinary\data\tables\user\commerce\inventory\item\special\SpecialItemsEntityInterface {
    public dynamic $logUtil = null;
    public dynamic $basicItemData = null;
    public dynamic $tableName = null;
    public static bool $jci_SpecialItemsEntity = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialItemsEntity) {
            return;
        }
        self::$jci_SpecialItemsEntity = true;
    }

    public function initFields_SpecialItemsEntity(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        $this->tableName = 'specialitems';
        return $this;
    }
    public function jinit_SpecialItemsEntity_0(): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\InventoryDbInitInfo())->jinit_InventoryDbInitInfo_0());
        $this->initFields_SpecialItemsEntity();
        $this->setTableName_1($this->tableName);
        return $this;
    }
    public function insert_1(dynamic $values): void {
        try {
            parent::insert_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->INSERT);
            }
        } catch (\Throwable $jxN72144) {
            $jcN72144 = \JR::caught($jxN72144);
            if (($jcN72144 is \java\lang\Exception)) {
                $e = $jcN72144;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->INSERT, $e);
            }
            } else {
                throw $jxN72144;
            }
        }
    }
    public function delete_1(dynamic $value): void {
        try {
            parent::deleteWhere_2($this->basicItemData->ID, $value);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->commonStrings->delete);
            }
        } catch (\Throwable $jxN72502) {
            $jcN72502 = \JR::caught($jxN72502);
            if (($jcN72502 is \java\lang\Exception)) {
                $e = $jcN72502;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->delete, $e);
            }
            } else {
                throw $jxN72502;
            }
        }
    }
    public function createTableStatement_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->CREATE_TABLE)->append_1($this->tableName)->append_1($this->sqlStrings->START)->append_1($this->basicItemData->ID)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->basicItemData->NUMBER)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\special\SpecialItemData::$START_TIME)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\user\commerce\inventory\item\special\SpecialItemData::$END_TIME)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->basicItemData->PRICE)->append_1(' DECIMAL (11,2) NOT NULL,')->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->sqlStrings->PRIMARY_KEY)->append_1($this->basicItemData->ID)->append_1($this->sqlStrings->END);
        return $stringBuffer->toString_0();
    }
    public function createTable_0(): dynamic {
        return parent::createTable_1($this->createTableStatement_0());
    }
    public function update_1(dynamic $updatedValues): void {
        parent::updateWhere_3($this->basicItemData->ID, $updatedValues->get_1($this->basicItemData->ID), $updatedValues);
    }
    public function dropTable_0(): dynamic {
        return parent::dropTable_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialItemsEntity(): void {
    \org\allbinary\data\tables\user\commerce\inventory\item\special\SpecialItemsEntity::jclinit();
}

