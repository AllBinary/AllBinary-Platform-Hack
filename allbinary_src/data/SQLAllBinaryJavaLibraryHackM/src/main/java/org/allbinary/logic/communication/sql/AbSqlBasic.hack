// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\sql;

class AbSqlBasic extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $sqlConnectionPool = null;
    public dynamic $databaseConnectionInfoInterface = null;
    public int $connectAttemptCounter = 0;
    public dynamic $conn = null;
    public dynamic $stringUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $commonSeps = null;
    public dynamic $stdUtil = null;
    public dynamic $sqlTypeStrings = null;
    public dynamic $sqlStrings = null;
    public dynamic $INSERT = null;
    public dynamic $UPDATE = null;
    public dynamic $FAILED_SQL_STATEMENT = null;
    public dynamic $SUCCESS_SQL_STATEMENT = null;
    public dynamic $METHOD_EXECUTED_SQL_STATEMENT = null;
    public dynamic $METHOD_CREATE = null;
    public dynamic $DATABASE_CREATED_LABEL = null;
    public dynamic $DATABASE_CREATION_FAILED_LABEL = null;
    public dynamic $SQL_CONNECTION_FAILED = null;
    public dynamic $SQL_CONNECTION_RETRYING = null;
    public dynamic $SQL_CONNECTION_RETRY = null;
    public dynamic $METHOD_CREATE_CONNECTION = null;
    public dynamic $METHOD_INITIALIZE = null;
    public dynamic $LOAD_JDBC_DRIVER_FAILED_LABEL = null;
    public static bool $jci_AbSqlBasic = false;

    public static function jclinit(): void {
        if (self::$jci_AbSqlBasic) {
            return;
        }
        self::$jci_AbSqlBasic = true;
    }

    public function initFields_AbSqlBasic(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->sqlConnectionPool = \org\allbinary\logic\communication\sql\connection\pool\SqlConnectionPool::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->stdUtil = \org\allbinary\logic\StdUtil::getInstance_0();
        $this->sqlTypeStrings = \org\allbinary\logic\communication\sql\SqlTypeStrings::getInstance_0();
        $this->sqlStrings = \org\allbinary\logic\communication\sql\SqlStrings::getInstance_0();
        $this->INSERT = 'insert';
        $this->UPDATE = 'update';
        $this->FAILED_SQL_STATEMENT = "Failed\nSQL Statement: ";
        $this->SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: ";
        $this->METHOD_EXECUTED_SQL_STATEMENT = 'executedSQLStatement';
        $this->METHOD_CREATE = 'create';
        $this->DATABASE_CREATED_LABEL = 'Database Created: ';
        $this->DATABASE_CREATION_FAILED_LABEL = 'Database Creation Failed: ';
        $this->SQL_CONNECTION_FAILED = 'SQL Connection Failed';
        $this->SQL_CONNECTION_RETRYING = 'SQL Connection Retrying';
        $this->SQL_CONNECTION_RETRY = 'SQL Connection Retry';
        $this->METHOD_CREATE_CONNECTION = 'createConnection()';
        $this->METHOD_INITIALIZE = 'initialize';
        $this->LOAD_JDBC_DRIVER_FAILED_LABEL = 'Load JDBC Driver Failed: ';
        return $this;
    }
    public function jinit_AbSqlBasic_1(dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_AbSqlBasic();
        $this->databaseConnectionInfoInterface = $databaseConnectionInfoInterface;
        $this->connectAttemptCounter = 0;
        $this->conn = null;
        return $this;
    }
    public function executeSQLStatement_1(dynamic $statement): dynamic {
        try {
            $this->initialize_0();
            $stmt = $this->conn->createStatement_0();
            $stmt->execute_1($statement);
            $rset = $stmt->getResultSet_0();
            $stmt->close_0();
            $tempConnection = $this->conn;
            $this->conn = null;
            $this->sqlConnectionPool->add_2($this->getDatabaseConnectionInfoInterface_0()->getUrl_0(), $tempConnection);
            return $rset;
        } catch (\Throwable $jxN76137) {
            $jcN76137 = \JR::caught($jxN76137);
            if (($jcN76137 is \java\sql\SQLException)) {
                $e = $jcN76137;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::s($this->FAILED_SQL_STATEMENT) . \JR::s($statement)), $this, $this->METHOD_EXECUTED_SQL_STATEMENT, $e);
            }
            $this->conn->close_0();
            $this->conn = null;
            throw \JR::t($e);
            } else {
                throw $jxN76137;
            }
        }
    }
    public function create_1(dynamic $databaseName): dynamic {
        try {
            $this->executeSQLStatement_1((\JR::s($this->sqlStrings->CREATE_DATABASE) . \JR::s($databaseName)));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3((\JR::s($this->DATABASE_CREATED_LABEL) . \JR::s($databaseName)), $this, $this->METHOD_CREATE);
            }
            return (\JR::s($databaseName) . \JR::s($this->sqlStrings->CREATE_RETURN));
        } catch (\Throwable $jxN76734) {
            $jcN76734 = \JR::caught($jxN76734);
            if (($jcN76734 is \java\lang\Exception)) {
                $e = $jcN76734;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4((\JR::s($this->DATABASE_CREATION_FAILED_LABEL) . \JR::s($databaseName)), $this, $this->METHOD_CREATE, $e);
            }
            return (\JR::s($this->DATABASE_CREATION_FAILED_LABEL) . \JR::s($databaseName));
            } else {
                throw $jxN76734;
            }
        }
    }
    public function createConnection_0(): void {
        try {
            $this->conn = $this->sqlConnectionPool->get_1($this->getDatabaseConnectionInfoInterface_0()->getUrl_0());
        } catch (\Throwable $jxN77208) {
            $jcN77208 = \JR::caught($jxN77208);
            if (($jcN77208 is \java\sql\SQLException)) {
                $se = $jcN77208;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4($this->SQL_CONNECTION_RETRYING, $this, $this->METHOD_CREATE_CONNECTION, $se);
            }
            try {
                \java\lang\Thread::currentThread_0()->sleep_1(2000);
                if (($this->connectAttemptCounter < 10)) {
                    $this->connectAttemptCounter = \JR::i32($this->connectAttemptCounter + 1);
                    $this->initialize_0();
                }
            } catch (\Throwable $jxN77411) {
                $jcN77411 = \JR::caught($jxN77411);
                if (($jcN77411 is \java\lang\Exception)) {
                    $e = $jcN77411;
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                    $this->logUtil->put_4((\JR::s($this->SQL_CONNECTION_RETRY) . \JR::s($se->getMessage_0())), $this, $this->METHOD_CREATE_CONNECTION, $e);
                }
                } else {
                    throw $jxN77411;
                }
            }
            } else {
                throw $jxN77208;
            }
        }
    }
    public function initialize_0(): void {
        try {
            {
                try {
                    $loader = \java\lang\Thread::currentThread_0()->getContextClassLoader_0();
                    $jdbcDriverClass = $loader->loadClass_1($this->getDatabaseConnectionInfoInterface_0()->getJdbcDriver_0());
                    $jdbcDriverClass->newInstance_0();
                } catch (\Throwable $jxN77769) {
                    $jcN77769 = \JR::caught($jxN77769);
                    if (($jcN77769 is \java\lang\Exception)) {
                        $e = $jcN77769;
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                        $this->logUtil->put_4((\JR::s($this->LOAD_JDBC_DRIVER_FAILED_LABEL) . \JR::s($this->getDatabaseConnectionInfoInterface_0()->getJdbcDriver_0())), $this, $this->METHOD_INITIALIZE, $e);
                    }
                    } else {
                        throw $jxN77769;
                    }
                }
            }
            $this->createConnection_0();
        } catch (\Throwable $jxN77752) {
            $jcN77752 = \JR::caught($jxN77752);
            if (($jcN77752 is \java\lang\Exception)) {
                $se = $jcN77752;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGINGERROR)) {
                $this->logUtil->put_4($this->SQL_CONNECTION_FAILED, $this, $this->METHOD_INITIALIZE, $se);
            }
            } else {
                throw $jxN77752;
            }
        }
    }
    public function getDatabaseConnectionInfoInterface_0(): dynamic {
        return $this->databaseConnectionInfoInterface;
    }
    public function setDatabaseConnectionInfoInterface_1(dynamic $databaseConnectionInfoInterface): void {
        $this->databaseConnectionInfoInterface = $databaseConnectionInfoInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbSqlBasic(): void {
    \org\allbinary\logic\communication\sql\AbSqlBasic::jclinit();
}

