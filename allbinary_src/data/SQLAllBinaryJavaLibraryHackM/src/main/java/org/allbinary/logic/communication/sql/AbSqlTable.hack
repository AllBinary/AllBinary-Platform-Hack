// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\sql;

class AbSqlTable extends \org\allbinary\logic\communication\sql\AbSqlBasic {
    public dynamic $logUtil = null;
    public dynamic $tableName = null;
    public dynamic $METHOD_CREATED_TABLE = null;
    public dynamic $METHOD_DROP_TABLE = null;
    public dynamic $TABLE_CREATION_SUCCESS = null;
    public dynamic $DROPPED_SUCCESS = null;
    public static bool $jci_AbSqlTable = false;

    public static function jclinit(): void {
        if (self::$jci_AbSqlTable) {
            return;
        }
        self::$jci_AbSqlTable = true;
    }

    public function initFields_AbSqlTable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->METHOD_CREATED_TABLE = 'createTable()';
        $this->METHOD_DROP_TABLE = 'dropTable()';
        $this->TABLE_CREATION_SUCCESS = 'Table Creation Successful: ';
        $this->DROPPED_SUCCESS = ' Dropped Successfully';
        return $this;
    }
    public function jinit_AbSqlTable_1(dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_AbSqlBasic_1($databaseConnectionInfoInterface);
        $this->initFields_AbSqlTable();
        return $this;
    }
    public function setTableName_1(dynamic $tableName): void {
        $this->tableName = $tableName;
    }
    public function getTableName_0(): dynamic {
        return $this->tableName;
    }
    public function createTable_1(dynamic $data): dynamic {
        try {
            $this->executeSQLStatement_1($data);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((((\JR::s($this->TABLE_CREATION_SUCCESS) . \JR::s($this->tableName)) . ' with statement: ') . \JR::s($data)), $this, $this->METHOD_CREATED_TABLE);
            }
            return (\JR::s($this->tableName) . \JR::s($this->sqlStrings->CREATE_RETURN));
        } catch (\Throwable $jxN70953) {
            $jcN70953 = \JR::caught($jxN70953);
            if (($jcN70953 is \java\lang\Exception)) {
                $e = $jcN70953;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4(((('Table Creation Failed: ' . \JR::s($this->tableName)) . ' with statement: ') . \JR::s($data)), $this, $this->METHOD_CREATED_TABLE, $e);
            }
            return (('Failed to Create ' . \JR::s($this->tableName)) . ' table.');
            } else {
                throw $jxN70953;
            }
        }
    }
    public function dropTable_0(): dynamic {
        $sqlStatement = (\JR::s($this->sqlStrings->DROP_TABLE) . \JR::s($this->tableName));
        try {
            $this->executeSQLStatement_1($sqlStatement);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::str($this->SUCCESS_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_DROP_TABLE);
            }
            return (\JR::s($this->tableName) . \JR::s($this->DROPPED_SUCCESS));
        } catch (\Throwable $jxN71513) {
            $jcN71513 = \JR::caught($jxN71513);
            if (($jcN71513 is \java\lang\Exception)) {
                $e = $jcN71513;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_DROP_TABLE, $e);
            }
            return (('Failed to Drop ' . \JR::s($this->tableName)) . ' table.');
            } else {
                throw $jxN71513;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbSqlTable(): void {
    \org\allbinary\logic\communication\sql\AbSqlTable::jclinit();
}

