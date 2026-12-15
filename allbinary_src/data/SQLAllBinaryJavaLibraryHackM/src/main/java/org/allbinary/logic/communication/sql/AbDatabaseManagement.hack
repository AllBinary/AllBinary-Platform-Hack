// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\sql;

class AbDatabaseManagement extends \org\allbinary\logic\communication\sql\AbSqlBean {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $sqlCommandLog = null;
    public dynamic $GRANT_ALL = null;
    public dynamic $DOT_STAR = null;
    public dynamic $TO = null;
    public dynamic $AT_LOCALHOST = null;
    public dynamic $IDENTIFIED_BY = null;
    public dynamic $WITH_GRANT_OPTION = null;
    public dynamic $FAILED = null;
    public dynamic $GET_HOST_NAME = null;
    public dynamic $METHOD_ADD_USER = null;
    public dynamic $METHOD_ADD_USERS = null;
    public dynamic $METHOD_ADD_DB = null;
    public dynamic $METHOD_ADD_DATABASES = null;
    public dynamic $METHOD_ADD_TABLES = null;
    public dynamic $UNABLE_TO_CREATE_USER = null;
    public dynamic $UNABLE_TO_CREATE_DATABASE = null;
    public dynamic $UNABLE_TO_CREATE_TABLES = null;
    public dynamic $ADD_TABLES_RESULTS_LABEL = null;
    public static bool $jci_AbDatabaseManagement = false;

    public static function jclinit(): void {
        if (self::$jci_AbDatabaseManagement) {
            return;
        }
        self::$jci_AbDatabaseManagement = true;
    }

    public function initFields_AbDatabaseManagement(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->sqlCommandLog = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $this->GRANT_ALL = 'GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ';
        $this->DOT_STAR = '.*';
        $this->TO = ' TO ';
        $this->AT_LOCALHOST = '@localhost';
        $this->IDENTIFIED_BY = ' IDENTIFIED BY \'';
        $this->WITH_GRANT_OPTION = '\' WITH GRANT OPTION';
        $this->FAILED = 'Failed';
        $this->GET_HOST_NAME = 'getHostName()';
        $this->METHOD_ADD_USER = 'addUser()';
        $this->METHOD_ADD_USERS = 'addUsers()';
        $this->METHOD_ADD_DB = 'addDb()';
        $this->METHOD_ADD_DATABASES = 'addDatabases()';
        $this->METHOD_ADD_TABLES = 'addTables()';
        $this->UNABLE_TO_CREATE_USER = 'Unable to Create User: ';
        $this->UNABLE_TO_CREATE_DATABASE = 'Unable to Create Database: ';
        $this->UNABLE_TO_CREATE_TABLES = 'Unable to Create Tables';
        $this->ADD_TABLES_RESULTS_LABEL = 'Add Table Results: ';
        return $this;
    }
    public function jinit_AbDatabaseManagement_1_DatabaseConnectionInfoInterface(dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_AbSqlBean_1($databaseConnectionInfoInterface);
        $this->initFields_AbDatabaseManagement();
        return $this;
    }
    public function jinit_AbDatabaseManagement_1_DbConnectionInfo(dynamic $connectionInfo): this {
        $this->jinit_AbSqlBean_1($connectionInfo);
        $this->initFields_AbDatabaseManagement();
        return $this;
    }
    public function getHostName_0(): dynamic {
        try {
            $addr = \java\net\InetAddress::getLocalHost_0();
            return $addr->getHostName_0();
        } catch (\Throwable $jxN71381) {
            $jcN71381 = \JR::caught($jxN71381);
            if (($jcN71381 is \java\lang\Exception)) {
                $e = $jcN71381;
            $this->logUtil->put_4($this->FAILED, $this, $this->GET_HOST_NAME, $e);
            return null;
            } else {
                throw $jxN71381;
            }
        }
    }
    public function addDbUser_4(dynamic $hostName, dynamic $db, dynamic $userName, dynamic $password): bool {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->GRANT_ALL);
        $stringBuffer->append_1($db);
        $stringBuffer->append_1($this->DOT_STAR);
        $stringBuffer->append_1($this->TO);
        $stringBuffer->append_1($userName);
        $stringBuffer->append_1($hostName);
        $stringBuffer->append_1($this->IDENTIFIED_BY);
        $stringBuffer->append_1($password);
        $stringBuffer->append_1($this->WITH_GRANT_OPTION);
        $sqlStatement = $stringBuffer->toString_0();
        $this->sqlCommandLog->append_1($sqlStatement);
        $this->sqlCommandLog->append_1($this->commonSeps->NEW_LINE);
        parent::executeSQLStatement_1($sqlStatement);
        return true;
    }
    public function addDbUser_3(dynamic $db, dynamic $userName, dynamic $password): bool {
        try {
            $this->addDbUser_4($this->AT_LOCALHOST, $db, $userName, $password);
            $hostName = $this->getHostName_0();
            if (($hostName !== null)) {
                $this->addDbUser_4($hostName, $db, $userName, $password);
            }
            return true;
        } catch (\Throwable $jxN72185) {
            $jcN72185 = \JR::caught($jxN72185);
            if (($jcN72185 is \java\lang\Exception)) {
                $e = $jcN72185;
            $this->logUtil->put_4((\JR::s($this->UNABLE_TO_CREATE_USER) . \JR::s($userName)), $this, $this->METHOD_ADD_USER, $e);
            return false;
            } else {
                throw $jxN72185;
            }
        }
    }
    public function addDb_1(dynamic $db): dynamic {
        try {
            $sqlStatement = (\JR::s($this->sqlStrings->CREATE_DATABASE) . \JR::s($db));
            $this->sqlCommandLog->append_1($sqlStatement);
            $this->sqlCommandLog->append_1($this->commonSeps->NEW_LINE);
            parent::executeSQLStatement_1($sqlStatement);
            return true;
        } catch (\Throwable $jxN72564) {
            $jcN72564 = \JR::caught($jxN72564);
            if (($jcN72564 is \java\lang\Exception)) {
                $e = $jcN72564;
            $this->logUtil->put_4((\JR::s($this->UNABLE_TO_CREATE_DATABASE) . \JR::s($db)), $this, $this->METHOD_ADD_DB, $e);
            return false;
            } else {
                throw $jxN72564;
            }
        }
    }
    public function jinit_AbDatabaseManagement_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'DatabaseConnectionInfoInterface') || $a1 === null)) {
            return $this->jinit_AbDatabaseManagement_1_DatabaseConnectionInfoInterface($a1);
        }
        if ((\JR::isA($a1, 'DbConnectionInfo') || $a1 === null)) {
            return $this->jinit_AbDatabaseManagement_1_DbConnectionInfo($a1);
        }
        return $this->jinit_AbDatabaseManagement_1_DatabaseConnectionInfoInterface($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_AbDatabaseManagement(): void {
    \org\allbinary\logic\communication\sql\AbDatabaseManagement::jclinit();
}

