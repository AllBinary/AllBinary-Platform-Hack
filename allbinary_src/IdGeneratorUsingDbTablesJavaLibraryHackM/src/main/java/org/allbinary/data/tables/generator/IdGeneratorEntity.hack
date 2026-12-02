// Generated Code Do Not Modify
namespace org\allbinary\data\tables\generator;

class IdGeneratorEntity extends \org\allbinary\logic\communication\sql\AbSqlBean implements \org\allbinary\data\tables\generator\IdGeneratorEntityInterface {
    public dynamic $logUtil = null;
    public dynamic $tableName = null;
    public dynamic $tableData = null;
    public dynamic $NAME = null;
    public dynamic $VALUE = null;
    public static bool $jci_IdGeneratorEntity = false;

    public static function jclinit(): void {
        if (self::$jci_IdGeneratorEntity) {
            return;
        }
        self::$jci_IdGeneratorEntity = true;
    }

    public function initFields_IdGeneratorEntity(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->tableName = 'idgenerator';
        $this->NAME = 'NAME';
        $this->VALUE = 'VALUE';
        return $this;
    }
    public function jinit_IdGeneratorEntity_0(): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0());
        $this->initFields_IdGeneratorEntity();
        $this->tableData = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->sqlStrings->CREATE_TABLE)->append_1($this->tableName)->append_1($this->sqlStrings->START)->append_1($this->NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1($this->VALUE)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->sqlStrings->PRIMARY_KEY)->append_1($this->NAME)->append_1($this->sqlStrings->END)->toString_0();
        parent::setTableName_1($this->tableName);
        return $this;
    }
    public function get_1(dynamic $name): dynamic {
        $keysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $keysAndValues->put_2($this->NAME, $name);
        $hashMap = parent::getRow_1($keysAndValues);
        if ((\JS::compareTo_1(($hashMap->get_1($this->NAME)), $name) != 0)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('results do not match'));
        }
        $value = $hashMap->get_1($this->VALUE);
        return \java\lang\Long::parseLong_1($value);
    }
    public function insert_1(dynamic $values): void {
        try {
            parent::insert_1($values);
            $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->INSERT);
        } catch (\Throwable $jxN72822) {
            $jcN72822 = \JR::caught($jxN72822);
            if (($jcN72822 is \java\lang\Exception)) {
                $e = $jcN72822;
            $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->INSERT, $e);
            } else {
                throw $jxN72822;
            }
        }
    }
    public function delete_1(dynamic $value): void {
        try {
            parent::deleteWhere_2($this->NAME, $value);
            $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->commonStrings->delete);
        } catch (\Throwable $jxN73060) {
            $jcN73060 = \JR::caught($jxN73060);
            if (($jcN73060 is \java\lang\Exception)) {
                $e = $jcN73060;
            $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->delete, $e);
            } else {
                throw $jxN73060;
            }
        }
    }
    public function update_2(dynamic $name, dynamic $value): void {
        $map = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $map->put_2($this->NAME, $name);
        $map->put_2($this->VALUE, \JN::toString_0($value));
        $this->update_1($map);
    }
    public function update_1(dynamic $hashMap): void {
        parent::updateWhere_3($this->NAME, $hashMap->get_1($this->NAME), $hashMap);
    }
    public function createTable_0(): dynamic {
        $returnStr = parent::createTable_1($this->tableData);
        return $returnStr;
    }
    public function dropTable_0(): dynamic {
        return parent::dropTable_0();
    }
    public function deleteWhere_2(dynamic $key, dynamic $value): void {
        parent::deleteWhere_2($key, $value);
    }
}

<<__DynamicallyCallable>>
function jclinit_IdGeneratorEntity(): void {
    \org\allbinary\data\tables\generator\IdGeneratorEntity::jclinit();
}

