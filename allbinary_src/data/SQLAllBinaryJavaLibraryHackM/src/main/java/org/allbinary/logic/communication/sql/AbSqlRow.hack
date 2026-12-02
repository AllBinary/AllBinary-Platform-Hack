// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\sql;

class AbSqlRow extends \org\allbinary\logic\communication\sql\AbSqlColumn {
    public dynamic $logUtil = null;
    public dynamic $EQUAL_QUOTE = null;
    public dynamic $ESCAPE_QUOTES = null;
    public dynamic $GET_ROW = null;
    public dynamic $METHOD_GET_ROW = null;
    public dynamic $METHOD_GET_ROWS = null;
    public dynamic $METHOD_GET_ALL_ROWS = null;
    public dynamic $METHOD_UPDATE_WHERE = null;
    public dynamic $METHOD_GET_ROWS_WHERE_BETWEEN = null;
    public dynamic $METHOD_DELETE_WHERE = null;
    public dynamic $ROW_VALUE_LABEL = null;
    public dynamic $ROW_VALUES_LABEL = null;
    public dynamic $NO_RESULTS_IN_RESULT_SET = null;
    public dynamic $COLUMN_NAME_LABEL = null;
    public dynamic $INSERT_END = null;
    public static bool $jci_AbSqlRow = false;

    public static function jclinit(): void {
        if (self::$jci_AbSqlRow) {
            return;
        }
        self::$jci_AbSqlRow = true;
    }

    public function initFields_AbSqlRow(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->EQUAL_QUOTE = "=\"";
        $this->ESCAPE_QUOTES = "\\\"";
        $this->GET_ROW = 'Row Value: ';
        $this->METHOD_GET_ROW = 'getRow()';
        $this->METHOD_GET_ROWS = 'getRows()';
        $this->METHOD_GET_ALL_ROWS = 'getAllRows()';
        $this->METHOD_UPDATE_WHERE = 'updateWhere()';
        $this->METHOD_GET_ROWS_WHERE_BETWEEN = 'getRowsWhereBetween()';
        $this->METHOD_DELETE_WHERE = 'deleteWhere()';
        $this->ROW_VALUE_LABEL = 'Row Value: ';
        $this->ROW_VALUES_LABEL = 'Row Values: ';
        $this->NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet';
        $this->COLUMN_NAME_LABEL = 'columnName: ';
        $this->INSERT_END = '\')';
        return $this;
    }
    public function jinit_AbSqlRow_1(dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_AbSqlColumn_1($databaseConnectionInfoInterface);
        $this->initFields_AbSqlRow();
        return $this;
    }
    public function getValue_1(dynamic $value): dynamic {
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($value)) {
            return $this->stringUtil->EMPTY_STRING;
        } else {
            return $value;
        }
    }
    public function updateWhere_3(dynamic $key, dynamic $value, dynamic $updatedKeyValuePairs): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->UPDATE);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->SET);
        try {
            $keyArray = $updatedKeyValuePairs->keySet_0()->toArray_0();
            $size = \JR::alen($keyArray);
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $columnName = \JV::toString_0($keyArray->a[$i]);
                $stringBuffer->append_1($this->commonSeps->SPACE);
                $stringBuffer->append_1($columnName);
                $stringBuffer->append_1($this->EQUAL_QUOTE);
                $columnValue = $updatedKeyValuePairs->get_1($columnName);
                if (($columnValue === null)) {
                    $columnValue = $this->stringUtil->EMPTY_STRING;
                } else {
                    $columnValue = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2($this->sqlStrings->CLOSE_QUOTE, $this->ESCAPE_QUOTES)->all_1($columnValue);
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
                $this->logUtil->putF_3((\JR::str($this->SUCCESS_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_UPDATE_WHERE);
            }
        } catch (\Throwable $jxN72575) {
            $jcN72575 = \JR::caught($jxN72575);
            if (($jcN72575 is \java\lang\Exception)) {
                $e = $jcN72575;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4(\JR::arith('PLUS', $this->FAILED_SQL_STATEMENT, $stringBuffer), $this, $this->METHOD_UPDATE_WHERE, $e);
            }
            } else {
                throw $jxN72575;
            }
        }
    }
    public function updateWhere_2(dynamic $whereKeyValuePairs, dynamic $updatedKeyValuePairs): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->UPDATE);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->SET);
        try {
            $keyArray = $updatedKeyValuePairs->keySet_0()->toArray_0();
            $size = \JR::alen($keyArray);
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $columnName = \JV::toString_0($keyArray->a[$i]);
                $stringBuffer->append_1($this->commonSeps->SPACE);
                $stringBuffer->append_1($columnName);
                $stringBuffer->append_1($this->EQUAL_QUOTE);
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $this->logUtil->putF_3((\JR::s($this->COLUMN_NAME_LABEL) . \JR::s($columnName)), $this, $this->METHOD_UPDATE_WHERE);
                }
                $columnValue = $updatedKeyValuePairs->get_1($columnName);
                if (($columnValue === null)) {
                    $columnValue = $this->stringUtil->EMPTY_STRING;
                } else {
                    $columnValue = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2($this->sqlStrings->CLOSE_QUOTE, $this->ESCAPE_QUOTES)->all_1($columnValue);
                }
                $stringBuffer->append_1($this->getValue_1($columnValue));
                $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
                if (($i < \JR::i32($size - 1))) {
                    $stringBuffer->append_1($this->commonSeps->COMMA);
                }
            }
            $stringBuffer->append_1($this->sqlStrings->WHERE);
            $set = $whereKeyValuePairs->keySet_0();
            $keyArray2 = $set->toArray_0();
            $size2 = \JR::alen($keyArray2);
            $i = 0;
            for (; ($i < $size2); $i = \JR::i32($i + 1)) {
                $key = $keyArray2->a[$i];
                $value = $whereKeyValuePairs->get_1($key);
                {
                    $stringBuffer->append_1($key);
                    $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
                    $stringBuffer->append_1($this->getValue_1($value));
                    $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
                    if (($i < \JR::i32($size2 - 1))) {
                        $stringBuffer->append_1($this->sqlStrings->AND);
                    }
                }
            }
            $sqlStatement = $stringBuffer->toString_0();
            $this->executeSQLStatement_1($sqlStatement);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::str($this->SUCCESS_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_UPDATE_WHERE);
            }
        } catch (\Throwable $jxN74160) {
            $jcN74160 = \JR::caught($jxN74160);
            if (($jcN74160 is \java\lang\Exception)) {
                $e = $jcN74160;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4(\JR::arith('PLUS', $this->FAILED_SQL_STATEMENT, $stringBuffer), $this, $this->METHOD_UPDATE_WHERE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN74160;
            }
        }
    }
    public function deleteWhere_2(dynamic $key, dynamic $value): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->DELETE);
        $stringBuffer->append_1($this->sqlStrings->FROM);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->WHERE);
        $stringBuffer->append_1($key);
        $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
        $stringBuffer->append_1($value);
        $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
        try {
            $sqlStatement = $stringBuffer->toString_0();
            $this->executeSQLStatement_1($sqlStatement);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::str($this->SUCCESS_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_DELETE_WHERE);
            }
        } catch (\Throwable $jxN76516) {
            $jcN76516 = \JR::caught($jxN76516);
            if (($jcN76516 is \java\lang\Exception)) {
                $e = $jcN76516;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($stringBuffer->toString_0())), $this, $this->METHOD_DELETE_WHERE, $e);
            }
            } else {
                throw $jxN76516;
            }
        }
    }
    public function deleteWhere_1(dynamic $keysAndValues): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->DELETE);
        $stringBuffer->append_1($this->sqlStrings->FROM);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->WHERE);
        try {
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
            $this->executeSQLStatement_1($sqlStatement);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::str($this->SUCCESS_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_DELETE_WHERE);
            }
        } catch (\Throwable $jxN77189) {
            $jcN77189 = \JR::caught($jxN77189);
            if (($jcN77189 is \java\lang\Exception)) {
                $e = $jcN77189;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($stringBuffer->toString_0())), $this, $this->METHOD_DELETE_WHERE, $e);
            }
            } else {
                throw $jxN77189;
            }
        }
    }
    public function insert_1(dynamic $values): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->INSERT_INTO);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->VALUES);
        try {
            $i = 0;
            for (; ($i < \JR::i32($values->size_0() - 1)); $i = \JR::i32($i + 1)) {
                $value = $this->getValue_1($values->get_1($i));
                $value = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2($this->sqlStrings->ESCAPE, $this->sqlStrings->DOUBLE_ESCAPE)->all_1($value);
                $stringBuffer->append_1($value);
                $stringBuffer->append_1($this->sqlStrings->SINGLE_QUOTE_COMMA_SEP);
            }
            $value = $this->getValue_1($values->get_1(\JR::i32($values->size_0() - 1)));
            $value = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2($this->sqlStrings->ESCAPE, $this->sqlStrings->DOUBLE_ESCAPE)->all_1($value);
            $stringBuffer->append_1($value);
            $stringBuffer->append_1($this->INSERT_END);
            $sqlStatement = $stringBuffer->toString_0();
            $this->executeSQLStatement_1($sqlStatement);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::str($this->SUCCESS_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->INSERT);
            }
        } catch (\Throwable $jxN78404) {
            $jcN78404 = \JR::caught($jxN78404);
            if (($jcN78404 is \java\lang\Exception)) {
                $e = $jcN78404;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($stringBuffer->toString_0())), $this, $this->INSERT, $e);
            }
            } else {
                throw $jxN78404;
            }
        }
    }
    public function getRow_1(dynamic $keysAndValues): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT_ALL_FROM);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->WHERE);
        try {
            $result = \JR::nul();
            $set = $keysAndValues->keySet_0();
            $keyArray = $set->toArray_0();
            $size = \JR::alen($keyArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $key = $keyArray->a[$index];
                $value = \JR::newString($keysAndValues->get_1($key));
                $stringBuffer->append_1($key);
                $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
                $stringBuffer->append_1($this->getValue_1($value));
                $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
                if (($index < \JR::i32($size - 1))) {
                    $stringBuffer->append_1($this->sqlStrings->AND);
                }
            }
            $sqlStatement = $stringBuffer->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::s($this->sqlStrings->SQL_STATEMENT_LABEL) . \JR::s($sqlStatement)), $this, $this->METHOD_GET_ROW);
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
                    $this->logUtil->putF_3((\JR::s($this->ROW_VALUE_LABEL) . \JR::s($result->toString_0())), $this, $this->METHOD_GET_ROW);
                }
                return $result;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->putF_3($this->NO_RESULTS_IN_RESULT_SET, $this, $this->METHOD_GET_ROW);
            }
            return null;
        } catch (\Throwable $jxN79581) {
            $jcN79581 = \JR::caught($jxN79581);
            if (($jcN79581 is \java\lang\Exception)) {
                $e = $jcN79581;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4(\JR::arith('PLUS', $this->FAILED_SQL_STATEMENT, $stringBuffer), $this, $this->METHOD_GET_ROW, $e);
            }
            return null;
            } else {
                throw $jxN79581;
            }
        }
    }
    public function getRows_1(dynamic $keysAndValues): dynamic {
        return $this->getRows_2($keysAndValues, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
    }
    public function getRows_2(dynamic $keysAndValues, dynamic $more): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT_ALL_FROM);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->WHERE);
        try {
            $rows = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $set = $keysAndValues->keySet_0();
            $keyArray = $set->toArray_0();
            $size = \JR::alen($keyArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $key = $keyArray->a[$index];
                $value = \JR::newString($keysAndValues->get_1($key));
                $stringBuffer->append_1($key);
                $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
                $stringBuffer->append_1($this->getValue_1($value));
                $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
                if (($index < \JR::i32($size - 1))) {
                    $stringBuffer->append_1($this->sqlStrings->AND);
                }
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::s($this->sqlStrings->SQL_STATEMENT_LABEL) . \JR::str($stringBuffer)), $this, $this->METHOD_GET_ROWS);
            }
            $stringBuffer->append_1($more);
            $sqlStatement = $stringBuffer->toString_0();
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
                $resultAsString = $result->toString_0();
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $this->logUtil->putF_3((\JR::s($this->GET_ROW) . \JR::s($resultAsString)), $this, $this->METHOD_GET_ROWS);
                }
                $rows->add_1($result);
            }
            return $rows;
        } catch (\Throwable $jxN81629) {
            $jcN81629 = \JR::caught($jxN81629);
            if (($jcN81629 is \java\lang\Exception)) {
                $e = $jcN81629;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4(\JR::arith('PLUS', $this->FAILED_SQL_STATEMENT, $stringBuffer), $this, $this->METHOD_GET_ROWS, $e);
            }
            return null;
            } else {
                throw $jxN81629;
            }
        }
    }
    public function getAllRows_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT_ALL_FROM);
        $stringBuffer->append_1($this->getTableName_0());
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::s($this->sqlStrings->SQL_STATEMENT_LABEL) . \JR::str($stringBuffer)), $this, $this->METHOD_GET_ALL_ROWS);
            }
            $rows = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $sqlStatement = $stringBuffer->toString_0();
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
                    $this->logUtil->putF_3((\JR::s($this->ROW_VALUES_LABEL) . \JR::s($result->toString_0())), $this, $this->METHOD_GET_ALL_ROWS);
                }
                $rows->add_1($result);
            }
            return $rows;
        } catch (\Throwable $jxN83593) {
            $jcN83593 = \JR::caught($jxN83593);
            if (($jcN83593 is \java\lang\Exception)) {
                $e = $jcN83593;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4(\JR::arith('PLUS', $this->FAILED_SQL_STATEMENT, $stringBuffer), $this, $this->METHOD_GET_ALL_ROWS, $e);
            }
            return null;
            } else {
                throw $jxN83593;
            }
        }
    }
    public function getRowsWhereBetween_4(dynamic $whereKeyValuePairs, dynamic $betweenColumn, dynamic $smallest, dynamic $largest): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT_ALL_FROM);
        $stringBuffer->append_1($this->getTableName_0());
        try {
            $rows = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $stringBuffer->append_1($this->sqlStrings->WHERE);
            $set = $whereKeyValuePairs->keySet_0();
            $key = \JR::nul();
            $value = \JR::nul();
            $keyArray = $set->toArray_0();
            $size = \JR::alen($keyArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $key = $keyArray->a[$index];
                $value = $whereKeyValuePairs->get_1($key);
                $stringBuffer->append_1($key);
                $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
                $stringBuffer->append_1($this->getValue_1($value));
                $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
                $stringBuffer->append_1($this->sqlStrings->AND);
            }
            $stringBuffer->append_1($betweenColumn);
            $stringBuffer->append_1($this->sqlStrings->MORE_THAN_QUOTE);
            $stringBuffer->append_1($smallest);
            $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
            $stringBuffer->append_1($this->sqlStrings->AND);
            $stringBuffer->append_1($betweenColumn);
            $stringBuffer->append_1($this->sqlStrings->LESS_THAN_QUOTE);
            $stringBuffer->append_1($largest);
            $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
            $sqlStatement = $stringBuffer->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::s($this->sqlStrings->SQL_STATEMENT_LABEL) . \JR::s($sqlStatement)), $this, $this->METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            $rset = $this->executeSQLStatement_1($sqlStatement);
            $resultSetMetaData = $rset->getMetaData_0();
            $result = \JR::nul();
            $columnNames = \JR::nul();
            $columnCount = 0;
            $columnName = \JR::nul();
            $field = \JR::nul();
            while ($rset->next_0()) {
                $result = $this->stdUtil->createHashMap_0();
                $columnNames = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
                $columnCount = $resultSetMetaData->getColumnCount_0();
                $index = 1;
                for (; ($index <= $columnCount); $index = \JR::i32($index + 1)) {
                    $columnName = $resultSetMetaData->getColumnName_1($index);
                    $field = $rset->getString_1($columnName);
                    $result->put_2($columnName, $field);
                }
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $this->logUtil->putF_3((\JR::s($this->ROW_VALUE_LABEL) . \JR::s($result->toString_0())), $this, $this->METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                $rows->add_1($result);
            }
            return $rows;
        } catch (\Throwable $jxN84800) {
            $jcN84800 = \JR::caught($jxN84800);
            if (($jcN84800 is \java\lang\Exception)) {
                $e = $jcN84800;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4(\JR::arith('PLUS', $this->FAILED_SQL_STATEMENT, $stringBuffer), $this, $this->METHOD_GET_ROWS_WHERE_BETWEEN, $e);
            }
            return null;
            } else {
                throw $jxN84800;
            }
        }
    }
    public function getRowsWhereBetween_3(dynamic $betweenColumn, dynamic $smallest, dynamic $largest): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT_ALL_FROM);
        $stringBuffer->append_1($this->getTableName_0());
        try {
            $rows = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $stringBuffer->append_1($this->sqlStrings->WHERE);
            $stringBuffer->append_1($betweenColumn);
            $stringBuffer->append_1($this->sqlStrings->MORE_THAN_QUOTE);
            $stringBuffer->append_1($smallest);
            $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
            $stringBuffer->append_1($this->sqlStrings->AND);
            $stringBuffer->append_1($betweenColumn);
            $stringBuffer->append_1($this->sqlStrings->LESS_THAN_QUOTE);
            $stringBuffer->append_1($largest);
            $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
            $sqlStatement = $stringBuffer->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::s($this->sqlStrings->SQL_STATEMENT_LABEL) . \JR::s($sqlStatement)), $this, $this->METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            $rset = $this->executeSQLStatement_1($sqlStatement);
            $resultSetMetaData = $rset->getMetaData_0();
            $columnName = \JR::nul();
            $field = \JR::nul();
            $result = \JR::nul();
            $columnNames = \JR::nul();
            $columnCount = 0;
            while ($rset->next_0()) {
                $result = $this->stdUtil->createHashMap_0();
                $columnNames = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
                $columnCount = $resultSetMetaData->getColumnCount_0();
                $index = 1;
                for (; ($index <= $columnCount); $index = \JR::i32($index + 1)) {
                    $columnName = $resultSetMetaData->getColumnName_1($index);
                    $field = $rset->getString_1($columnName);
                    $result->put_2($columnName, $field);
                }
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $this->logUtil->putF_3((\JR::s($this->ROW_VALUE_LABEL) . \JR::s($result->toString_0())), $this, $this->METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                $rows->add_1($result);
            }
            return $rows;
        } catch (\Throwable $jxN87168) {
            $jcN87168 = \JR::caught($jxN87168);
            if (($jcN87168 is \java\lang\Exception)) {
                $e = $jcN87168;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4(\JR::arith('PLUS', $this->FAILED_SQL_STATEMENT, $stringBuffer), $this, $this->METHOD_GET_ROWS_WHERE_BETWEEN, $e);
            }
            return null;
            } else {
                throw $jxN87168;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbSqlRow(): void {
    \org\allbinary\logic\communication\sql\AbSqlRow::jclinit();
}

