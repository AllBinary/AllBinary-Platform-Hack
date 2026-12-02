// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class InitSql extends \java\lang\Object_ {
    public dynamic $stringUtil = null;
    public dynamic $commonSeps = null;
    public dynamic $sqlTypeStrings = null;
    public dynamic $sqlStrings = null;
    public dynamic $stdUtil = null;
    public dynamic $INSERT = null;
    public dynamic $UPDATE = null;
    public dynamic $databaseConnectionInfoInterface = null;
    public dynamic $userid = null;
    public dynamic $password = null;
    public dynamic $tableName = null;
    public dynamic $conn = null;
    public bool $useridAndPassword = false;
    public dynamic $SUCCESS_SQL_STATEMENT = null;
    public dynamic $FAILED_SQL_STATEMENT = null;
    public dynamic $INIT_SQL = null;
    public dynamic $commonStrings = null;
    public dynamic $EQUAL_QUOTE = null;
    public dynamic $METHOD_GET_ROW = null;
    public dynamic $METHOD_UPDATE_WHERE = null;
    public dynamic $ROW_VALUE_LABEL = null;
    public dynamic $NO_RESULTS_IN_RESULT_SET = null;
    public dynamic $INSERT_END = null;
    public static bool $jci_InitSql = false;

    public static function jclinit(): void {
        if (self::$jci_InitSql) {
            return;
        }
        self::$jci_InitSql = true;
    }

    public function initFields_InitSql(): this {
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->sqlTypeStrings = \org\allbinary\logic\communication\sql\SqlTypeStrings::getInstance_0();
        $this->sqlStrings = \org\allbinary\logic\communication\sql\SqlStrings::getInstance_0();
        $this->stdUtil = \org\allbinary\logic\StdUtil::getInstance_0();
        $this->INSERT = 'insert';
        $this->UPDATE = 'update';
        $this->SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: ";
        $this->FAILED_SQL_STATEMENT = "Failed\nSQL Statement: ";
        $this->INIT_SQL = 'InitSql';
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->EQUAL_QUOTE = "=\"";
        $this->METHOD_GET_ROW = 'getRow()';
        $this->METHOD_UPDATE_WHERE = 'updateWhere()';
        $this->ROW_VALUE_LABEL = 'Row Value: ';
        $this->NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet';
        $this->INSERT_END = '\')';
        return $this;
    }
    public function jinit_InitSql_1(dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_InitSql();
        $this->setDatabaseConnectionInfoInterface_1($databaseConnectionInfoInterface);
        return $this;
    }
    public function setTable_1(dynamic $tableName): void {
        $this->tableName = $tableName;
    }
    public function setDatabaseConnectionInfoInterface_1(dynamic $databaseConnectionInfoInterface): void {
        $this->databaseConnectionInfoInterface = $databaseConnectionInfoInterface;
    }
    public function createTable_1(dynamic $tableData): bool {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Creating Table: ');
            $stringBuffer->append_1($tableData);
            \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringBuffer->toString_0(), $this->INIT_SQL, 'createTable()');
            $this->executeSQLStatement_1($tableData);
            return true;
        } catch (\Throwable $jxN75527) {
            $jcN75527 = \JR::caught($jxN75527);
            if (($jcN75527 is \java\lang\Exception)) {
                $e = $jcN75527;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->INIT_SQL, 'createTable()', $e);
            }
            return false;
            } else {
                throw $jxN75527;
            }
        }
    }
    public function dropTable_0(): bool {
        $sqlStatement = (\JR::s($this->sqlStrings->DROP_TABLE) . \JR::s($this->tableName));
        try {
            $this->executeSQLStatement_1($sqlStatement);
            return true;
        } catch (\Throwable $jxN75999) {
            $jcN75999 = \JR::caught($jxN75999);
            if (($jcN75999 is \java\lang\Exception)) {
                $e = $jcN75999;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->INIT_SQL, 'dropTables()', $e);
            }
            return false;
            } else {
                throw $jxN75999;
            }
        }
    }
    public function getRow_1(dynamic $keysAndValues): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT_ALL_FROM);
        $stringBuffer->append_1($this->tableName);
        $stringBuffer->append_1($this->sqlStrings->WHERE);
        try {
            $result = \JR::nul();
            $set = $keysAndValues->keySet_0();
            $keyArray = $set->toArray_0();
            $size = \JR::alen($keyArray);
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $key = $keyArray->a[$i];
                $value = \JR::newString($keysAndValues->get_1($key));
                $stringBuffer->append_1($key);
                $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
                $stringBuffer->append_1($this->getValue_1($value));
                $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
                if (($i < \JR::i32($size - 1))) {
                    $stringBuffer->append_1($this->sqlStrings->AND);
                }
            }
            $sqlStatement = $stringBuffer->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3((\JR::s($this->sqlStrings->SQL_STATEMENT_LABEL) . \JR::s($sqlStatement)), $this->INIT_SQL, $this->METHOD_GET_ROW);
            }
            $rset = $this->executeSQLStatement_1($sqlStatement);
            $resultSetMetaData = $rset->getMetaData_0();
            while ($rset->next_0()) {
                $result = $this->stdUtil->createHashMap_0();
                $columnCount = $resultSetMetaData->getColumnCount_0();
                $index = 1;
                for (; ($index <= $columnCount); $index = \JR::i32($index + 1)) {
                    $columnName = $resultSetMetaData->getColumnName_1($index);
                    $field = $rset->getString_1($columnName);
                    $result->put_2($columnName, $field);
                }
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3((\JR::s($this->ROW_VALUE_LABEL) . \JR::s($result->toString_0())), $this->INIT_SQL, $this->METHOD_GET_ROW);
                }
                return $result;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->NO_RESULTS_IN_RESULT_SET, $this->INIT_SQL, $this->METHOD_GET_ROW);
            }
            return null;
        } catch (\Throwable $jxN76391) {
            $jcN76391 = \JR::caught($jxN76391);
            if (($jcN76391 is \java\lang\Exception)) {
                $e = $jcN76391;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4((\JR::s($this->FAILED_SQL_STATEMENT) . \JR::str($stringBuffer)), $this->INIT_SQL, $this->METHOD_GET_ROW, $e);
            }
            return null;
            } else {
                throw $jxN76391;
            }
        }
    }
    public function updateWhere_3(dynamic $key, dynamic $value, dynamic $updatedKeyValuePairs): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->UPDATE);
        $stringBuffer->append_1($this->tableName);
        $stringBuffer->append_1($this->sqlStrings->SET);
        try {
            $columnArray = $updatedKeyValuePairs->keySet_0()->toArray_0();
            $size = \JR::alen($columnArray);
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $columnName = \JV::toString_0($columnArray->a[$i]);
                $stringBuffer->append_1($this->commonSeps->SPACE);
                $stringBuffer->append_1($columnName);
                $stringBuffer->append_1($this->EQUAL_QUOTE);
                $columnValue = $updatedKeyValuePairs->get_1($columnName);
                if (($columnValue === null)) {
                    $columnValue = $this->stringUtil->EMPTY_STRING;
                } else {
                }
                $stringBuffer->append_1($this->getValue_1($columnValue));
                $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
                if (($i < \JR::i32($size - 1))) {
                    $stringBuffer->append_1($this->commonSeps->COMMA);
                }
            }
            $stringBuffer->append_1($this->sqlStrings->WHERE);
            $stringBuffer->append_1($key);
            $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
            $stringBuffer->append_1($this->getValue_1($value));
            $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
            $sqlStatement = $stringBuffer->toString_0();
            $this->executeSQLStatement_1($sqlStatement);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3((\JR::s($this->SUCCESS_SQL_STATEMENT) . \JR::s($sqlStatement)), $this->INIT_SQL, $this->METHOD_UPDATE_WHERE);
            }
        } catch (\Throwable $jxN78278) {
            $jcN78278 = \JR::caught($jxN78278);
            if (($jcN78278 is \java\lang\Exception)) {
                $e = $jcN78278;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4((\JR::s($this->FAILED_SQL_STATEMENT) . \JR::str($stringBuffer)), $this->INIT_SQL, $this->METHOD_UPDATE_WHERE, $e);
            }
            } else {
                throw $jxN78278;
            }
        }
    }
    public function insert_1(dynamic $values): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->INSERT_INTO);
        $stringBuffer->append_1($this->tableName);
        $stringBuffer->append_1($this->sqlStrings->VALUES);
        try {
            $size = $values->size_0();
            $i = 0;
            for (; ($i < \JR::i32($size - 1)); $i = \JR::i32($i + 1)) {
                $value = $this->getValue_1($values->get_1($i));
                $stringBuffer->append_1($value);
                $stringBuffer->append_1($this->sqlStrings->SINGLE_QUOTE_COMMA_SEP);
            }
            $value = $this->getValue_1($values->get_1(\JR::i32($values->size_0() - 1)));
            $stringBuffer->append_1($value);
            $stringBuffer->append_1($this->INSERT_END);
            $sqlStatement = $stringBuffer->toString_0();
            $this->executeSQLStatement_1($sqlStatement);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3((\JR::s($this->SUCCESS_SQL_STATEMENT) . \JR::s($sqlStatement)), $this->INIT_SQL, $this->INSERT);
            }
        } catch (\Throwable $jxN79736) {
            $jcN79736 = \JR::caught($jxN79736);
            if (($jcN79736 is \java\lang\Exception)) {
                $e = $jcN79736;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4((\JR::s($this->FAILED_SQL_STATEMENT) . \JR::s($stringBuffer->toString_0())), $this->INIT_SQL, $this->INSERT, $e);
            }
            } else {
                throw $jxN79736;
            }
        }
    }
    public function getValue_1(dynamic $value): dynamic {
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($value)) {
            return $this->stringUtil->EMPTY_STRING;
        } else {
            return $value;
        }
    }
    public function executeSQLStatement_1(dynamic $statement): dynamic {
        try {
            if (($this->conn === null)) {
                $this->initialize_0();
            }
            $stmt = $this->conn->createStatement_0();
            $stmt->execute_1($statement);
            $rset = $stmt->getResultSet_0();
            $stmt->close_0();
            return $rset;
        } catch (\Throwable $jxN80774) {
            $jcN80774 = \JR::caught($jxN80774);
            if (($jcN80774 is \java\sql\SQLException)) {
                $e = $jcN80774;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->INIT_SQL, 'executeSQLStatement()', $e);
            }
            throw \JR::t($e);
            } else if (($jcN80774 is \java\lang\Exception)) {
                $e = $jcN80774;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->INIT_SQL, 'executeSQLStatement()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN80774;
            }
        }
    }
    public function createConnection_0(): void {
        try {
            if (($this->useridAndPassword == true)) {
                $this->conn = \java\sql\DriverManager::getConnection_3($this->databaseConnectionInfoInterface->getUrl_0(), $this->userid, $this->password);
            } else {
                $this->conn = \java\sql\DriverManager::getConnection_1($this->databaseConnectionInfoInterface->getUrl_0());
            }
        } catch (\Throwable $jxN81387) {
            $jcN81387 = \JR::caught($jxN81387);
            if (($jcN81387 is \java\sql\SQLException)) {
                $se = $jcN81387;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->INIT_SQL, 'createConnection()', $se);
            throw \JR::t($se);
            } else {
                throw $jxN81387;
            }
        }
    }
    public function initialize_0(): void {
        try {
            try {
                $jdbcDriver = $this->databaseConnectionInfoInterface->getJdbcDriver_0();
                \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Loading DbConnnectionInfo: ')->append_1(\JR::getClass($this->databaseConnectionInfoInterface)->getName_0())->append_1(' Driver: ')->append_1($jdbcDriver)->toString_0(), $this->INIT_SQL, 'initialize()');
                \java\lang\Class_::forName_1($jdbcDriver)->newInstance_0();
            } catch (\Throwable $jxN81724) {
                $jcN81724 = \JR::caught($jxN81724);
                if (($jcN81724 is \java\lang\Exception)) {
                    $e = $jcN81724;
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::putOE_4(('LoadDriver Failed: ' . \JR::s($this->databaseConnectionInfoInterface->getJdbcDriver_0())), $this->INIT_SQL, 'initialize()', $e);
                }
                throw \JR::t($e);
                } else {
                    throw $jxN81724;
                }
            }
            if ((($this->userid === null) && ($this->password === null))) {
                $this->useridAndPassword = true;
            }
            $this->createConnection_0();
        } catch (\Throwable $jxN81716) {
            $jcN81716 = \JR::caught($jxN81716);
            if (($jcN81716 is \java\lang\Exception)) {
                $se = $jcN81716;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->INIT_SQL, 'initialize()', $se);
            }
            throw \JR::t($se);
            } else {
                throw $jxN81716;
            }
        }
    }
    public function getDatabaseConnectionInfoInterface_0(): dynamic {
        return $this->databaseConnectionInfoInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitSql(): void {
    \org\allbinary\business\init\InitSql::jclinit();
}

