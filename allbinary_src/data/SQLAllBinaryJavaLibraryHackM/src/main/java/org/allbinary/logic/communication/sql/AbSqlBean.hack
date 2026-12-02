// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\sql;

class AbSqlBean extends \org\allbinary\logic\communication\sql\AbSqlRow {
    public dynamic $logUtil = null;
    public dynamic $METHOD_GET_FIELD = null;
    public dynamic $METHOD_IS_SUBSET_OF_ENTRY = null;
    public static bool $jci_AbSqlBean = false;

    public static function jclinit(): void {
        if (self::$jci_AbSqlBean) {
            return;
        }
        self::$jci_AbSqlBean = true;
    }

    public function initFields_AbSqlBean(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->METHOD_GET_FIELD = 'getField';
        $this->METHOD_IS_SUBSET_OF_ENTRY = 'isSubsetOfEntry';
        return $this;
    }
    public function jinit_AbSqlBean_1(dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_AbSqlRow_1($databaseConnectionInfoInterface);
        $this->initFields_AbSqlBean();
        return $this;
    }
    public function getField_3(dynamic $key, dynamic $value, dynamic $requestedField): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT);
        $stringBuffer->append_1($requestedField);
        $stringBuffer->append_1($this->sqlStrings->FROM);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->WHERE);
        $stringBuffer->append_1($key);
        $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
        $stringBuffer->append_1($value);
        $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
        $sqlStatement = $stringBuffer->toString_0();
        try {
            $field = $this->stringUtil->EMPTY_STRING;
            $rset = $this->executeSQLStatement_1($sqlStatement);
            while ($rset->next_0()) {
                $field = $rset->getString_1($requestedField);
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $stringBuffer->delete_2(0, $stringBuffer->length_0());
                    $stringBuffer->append_1($this->sqlStrings->SQL_STATEMENT_LABEL);
                    $stringBuffer->append_1($sqlStatement);
                    $stringBuffer->append_1($this->sqlStrings->FIELD_VALUE);
                    $stringBuffer->append_1($field);
                    $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->METHOD_GET_FIELD);
                }
                return $field;
            }
            return null;
        } catch (\Throwable $jxN72027) {
            $jcN72027 = \JR::caught($jxN72027);
            if (($jcN72027 is \java\lang\Exception)) {
                $e = $jcN72027;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_GET_FIELD, $e);
            }
            return (\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($sqlStatement));
            } else {
                throw $jxN72027;
            }
        }
    }
    public function getField_2(dynamic $keysAndValues, dynamic $requestedField): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT);
        $stringBuffer->append_1($requestedField);
        $stringBuffer->append_1($this->sqlStrings->FROM);
        $stringBuffer->append_1($this->getTableName_0());
        $stringBuffer->append_1($this->sqlStrings->WHERE);
        try {
            $field = $this->stringUtil->EMPTY_STRING;
            $set = $keysAndValues->keySet_0();
            $keyArray = $set->toArray_0();
            $size = \JR::alen($keyArray);
            $key = \JR::nul();
            $value = \JR::nul();
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $key = $keyArray->a[$i];
                $value = \JR::newString($keysAndValues->get_1($key));
                $stringBuffer->append_1($key);
                $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
                $stringBuffer->append_1($value);
                $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
                if (($i < \JR::i32($size - 1))) {
                    $stringBuffer->append_1($this->sqlStrings->AND);
                }
            }
            $sqlStatement = $stringBuffer->toString_0();
            $rset = $this->executeSQLStatement_1($sqlStatement);
            while ($rset->next_0()) {
                $field = $rset->getString_1($requestedField);
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $stringBuffer->delete_2(0, $stringBuffer->length_0());
                    $stringBuffer->append_1($this->sqlStrings->SQL_STATEMENT_LABEL);
                    $stringBuffer->append_1($sqlStatement);
                    $stringBuffer->append_1($this->sqlStrings->FIELD_VALUE);
                    $stringBuffer->append_1($field);
                    $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->METHOD_GET_FIELD);
                }
                return $field;
            }
            return null;
        } catch (\Throwable $jxN73067) {
            $jcN73067 = \JR::caught($jxN73067);
            if (($jcN73067 is \java\lang\Exception)) {
                $e = $jcN73067;
            $sqlStatement = $stringBuffer->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_GET_FIELD, $e);
            }
            return (\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($sqlStatement));
            } else {
                throw $jxN73067;
            }
        }
    }
    public function isSubsetOfEntry_3(dynamic $key, dynamic $value, dynamic $columnsAndValues): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->SELECT);
        try {
            $keyArray = $columnsAndValues->keySet_0()->toArray_0();
            $size = \JR::alen($keyArray);
            $stringBuffer->append_1($this->commonSeps->SPACE);
            $stringBuffer->append_1($key);
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $stringBuffer->append_1($this->commonSeps->SPACE);
                $stringBuffer->append_1(\JV::toString_0($keyArray->a[$i]));
            }
            $stringBuffer->append_1($this->sqlStrings->FROM);
            $stringBuffer->append_1($this->getTableName_0());
            $stringBuffer->append_1($this->sqlStrings->WHERE);
            $stringBuffer->append_1($key);
            $stringBuffer->append_1($this->sqlStrings->EQUAL_QUOTE);
            $stringBuffer->append_1($value);
            $stringBuffer->append_1($this->sqlStrings->CLOSE_QUOTE);
            $sqlStatement = $stringBuffer->toString_0();
            $rset = $this->executeSQLStatement_1($sqlStatement);
            $columnName = \JR::nul();
            $field = \JR::nul();
            while ($rset->next_0()) {
                $keyArray2 = $columnsAndValues->keySet_0()->toArray_0();
                $size2 = \JR::alen($keyArray2);
                $i = 0;
                for (; ($i < $size2); $i = \JR::i32($i + 1)) {
                    $columnName = \JV::toString_0($keyArray2->a[$i]);
                    $field = \JV::toString_0($rset->getObject_1($columnName));
                    if ((\JS::compareTo_1($field, $columnsAndValues->get_1($columnName)) != 0)) {
                        return \org\allbinary\globals\GLOBALS2::$NOTASUBSET;
                    }
                }
            }
            if (($rset->getRow_0() != 1)) {
                return \org\allbinary\globals\GLOBALS2::$NOTASUBSET;
            } else {
                return \org\allbinary\globals\GLOBALS2::$ISASUBSET;
            }
        } catch (\Throwable $jxN74662) {
            $jcN74662 = \JR::caught($jxN74662);
            if (($jcN74662 is \java\lang\Exception)) {
                $e = $jcN74662;
            $sqlStatement = $stringBuffer->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($sqlStatement)), $this, $this->METHOD_IS_SUBSET_OF_ENTRY, $e);
            }
            return (\JR::str($this->FAILED_SQL_STATEMENT) . \JR::s($sqlStatement));
            } else {
                throw $jxN74662;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbSqlBean(): void {
    \org\allbinary\logic\communication\sql\AbSqlBean::jclinit();
}

