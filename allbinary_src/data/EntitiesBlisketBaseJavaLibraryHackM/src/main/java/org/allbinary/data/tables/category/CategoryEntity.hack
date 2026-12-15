// Generated Code Do Not Modify
namespace org\allbinary\data\tables\category;

class CategoryEntity extends \org\allbinary\logic\communication\sql\AbSqlBean implements \org\allbinary\data\tables\category\CategoryEntityInterface {
    public dynamic $logUtil = null;
    public dynamic $tableName = null;
    public static bool $jci_CategoryEntity = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryEntity) {
            return;
        }
        self::$jci_CategoryEntity = true;
    }

    public function initFields_CategoryEntity(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->tableName = 'categories';
        return $this;
    }
    public function jinit_CategoryEntity_1(dynamic $categoryFactoryInterface): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\InventoryDbInitInfo())->jinit_InventoryDbInitInfo_0());
        $this->initFields_CategoryEntity();
        $this->setTableName_1($this->tableName);
        return $this;
    }
    public function jinit_CategoryEntity_0(): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\InventoryDbInitInfo())->jinit_InventoryDbInitInfo_0());
        $this->initFields_CategoryEntity();
        $this->setTableName_1($this->tableName);
        return $this;
    }
    public function insert_1_Category(dynamic $category): void {
        try {
            $categoryVector = $category->toVector_0();
            $values = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $values->add_1($categoryVector->get_1(0));
            $values->add_1($categoryVector->get_1(1));
            parent::insert_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->INSERT);
            }
        } catch (\Throwable $jxN74170) {
            $jcN74170 = \JR::caught($jxN74170);
            if (($jcN74170 is \java\lang\Exception)) {
                $e = $jcN74170;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->INSERT, $e);
            }
            } else {
                throw $jxN74170;
            }
        }
    }
    public function delete_1(dynamic $value): void {
        try {
            parent::deleteWhere_2(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME, $value);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->commonStrings->delete);
            }
        } catch (\Throwable $jxN74706) {
            $jcN74706 = \JR::caught($jxN74706);
            if (($jcN74706 is \java\lang\Exception)) {
                $e = $jcN74706;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->delete, $e);
            }
            } else {
                throw $jxN74706;
            }
        }
    }
    public function createTableStatement_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->CREATE_TABLE);
        $stringBuffer->append_1($this->tableName);
        $stringBuffer->append_1($this->sqlStrings->START);
        $stringBuffer->append_1(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\category\CategoryData::getInstance_0()->LEVEL);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer->append_1($this->sqlStrings->PRIMARY_KEY);
        $stringBuffer->append_1(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME);
        $stringBuffer->append_1($this->sqlStrings->END);
        return $stringBuffer->toString_0();
    }
    public function createTable_0(): dynamic {
        return parent::createTable_1($this->createTableStatement_0());
    }
    public function update_1(dynamic $updatedValues): void {
        parent::updateWhere_3(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME, $updatedValues->get_1(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME), $updatedValues);
    }
    public function dropTable_0(): dynamic {
        return parent::dropTable_0();
    }
    public function insert_1_BasicArrayList(dynamic $values): void {
        parent::insert_1($values);
    }
    public function insert_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'Category') || $a1 === null)) {
            $this->insert_1_Category($a1); return;
        }
        if ((\JR::isA($a1, 'BasicArrayList') || $a1 === null)) {
            $this->insert_1_BasicArrayList($a1); return;
        }
        $this->insert_1_Category($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryEntity(): void {
    \org\allbinary\data\tables\category\CategoryEntity::jclinit();
}

