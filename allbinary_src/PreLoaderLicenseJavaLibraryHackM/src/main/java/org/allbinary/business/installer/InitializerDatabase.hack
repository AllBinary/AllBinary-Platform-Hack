// Generated Code Do Not Modify
namespace org\allbinary\business\installer;

class InitializerDatabase extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $adminDbUserName = null;
    public dynamic $adminDbPassword = null;
    public dynamic $adminJdbcDriver = null;
    public dynamic $adminSchema = null;
    public dynamic $adminServer = null;
    public dynamic $adminPort = null;
    public dynamic $initDb = null;
    public static bool $jci_InitializerDatabase = false;
    public static int $MAXDB = 30;
    public static int $MAX = 16;
    public static int $MIN = 4;
    public static int $MINPASSWORD = 0;

    public static function jclinit(): void {
        if (self::$jci_InitializerDatabase) {
            return;
        }
        self::$jci_InitializerDatabase = true;
    }

    public function initFields_InitializerDatabase(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InitializerDatabase_2_AbeClientInformationInterface_Map(dynamic $abeClientInformation, dynamic $map): this {
        $this->jinit_Object_0();
        $this->initFields_InitializerDatabase();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $keys = $map->keySet_0();
        $keyArray = $keys->toArray_0();
        $size = \JR::alen($keyArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $key = $keyArray->a[$index];
            $values = $map->get_1($key);
            $hashMap->put_2(\JR::newString($key), \JR::newString($values->a[0]));
            $stringBuffer->delete_2(0, $stringBuffer->length_0());
            $stringBuffer->append_1('key: ');
            $stringBuffer->append_1($key);
            $stringBuffer->append_1(' Value: ');
            $stringBuffer->append_1($values->a[0]);
            $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'getFormData()');
        }
        $this->getFormData_2($abeClientInformation, $hashMap);
        return $this;
    }
    public function jinit_InitializerDatabase_2_AbeClientInformationInterface_HashMap(dynamic $abeClientInformation, dynamic $initHashMap): this {
        $this->jinit_Object_0();
        $this->initFields_InitializerDatabase();
        $this->getFormData_2($abeClientInformation, $initHashMap);
        return $this;
    }
    public function getFormData_2(dynamic $abeClientInformation, dynamic $hashMap): void {
        try {
            $initializerData = \org\allbinary\business\installer\InitializerData::getInstance_0();
            $this->setAdminDbUserName_1($hashMap->get_1($initializerData->DBUSER));
            $this->setAdminDbPassword_1($hashMap->get_1($initializerData->DBPASSWORD));
            $this->setAdminJdbcDriver_1($hashMap->get_1($initializerData->ADMINJDBCDRIVER));
            $this->setAdminSchema_1($hashMap->get_1($initializerData->ADMINSCHEMA));
            $this->setAdminServer_1($hashMap->get_1($initializerData->ADMINSERVER));
            $this->setAdminPort_1($hashMap->get_1($initializerData->ADMINPORT));
            $dbConnectionInfo = (new \org\allbinary\business\init\db\DbConnectionInfo())->jinit_DbConnectionInfo_0();
            $adminDbName = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            $dbConnectionInfo->setJdbcDriver_1($this->getAdminJdbcDriver_0());
            $dbConnectionInfo->setName_1($adminDbName);
            $dbConnectionInfo->setUserName_1($this->getAdminDbUserName_0());
            $dbConnectionInfo->setPassword_1($this->getAdminDbPassword_0());
            $dbConnectionInfo->setSchema_1($this->getAdminSchema_0());
            $dbConnectionInfo->setServer_1($this->getAdminServer_0());
            $dbConnectionInfo->setPort_1($this->getAdminPort_0());
            $this->initDb = (new \org\allbinary\business\installer\DynamicInitDb())->jinit_DynamicInitDb_2($abeClientInformation, $dbConnectionInfo);
        } catch (\Throwable $jxN72632) {
            $jcN72632 = \JR::caught($jxN72632);
            if (($jcN72632 is \java\lang\Exception)) {
                $e = $jcN72632;
            $this->logUtil->put_4('Unable to get form data', $this, 'getFormData()', $e);
            } else {
                throw $jxN72632;
            }
        }
    }
    public function isJdbcDriverValid_1(dynamic $jdbcDriverClassPathString): bool {
        try {
            \java\lang\Class_::forName_1($jdbcDriverClassPathString)->newInstance_0();
            return true;
        } catch (\Throwable $jxN73599) {
            $jcN73599 = \JR::caught($jxN73599);
            if (($jcN73599 is \java\lang\Exception)) {
                $e = $jcN73599;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN73599;
            }
        }
    }
    public function isValid_0(): bool {
        $isValid = true;
        if ((!$this->isJdbcDriverValid_1($this->adminJdbcDriver))) {
            $isValid = false;
        }
        $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
        if ((!$stringValidationUtil->isValidRequired_3($this->adminDbUserName, self::$MIN, self::$MAX))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->adminDbPassword, self::$MINPASSWORD, self::$MAX))) {
            $isValid = false;
        }
        return $isValid;
    }
    public function getJdbcDriverValidationInfo_1(dynamic $jdbcDriver): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('The JDBC driver (');
        $stringBuffer->append_1($jdbcDriver);
        $stringBuffer->append_1(') you have provided is not valid.<br/>');
        return $stringBuffer->toString_0();
    }
    public function getInvalidInfo_0(): dynamic {
        $isValid = true;
        $isJdbcDriversValid = true;
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        if ((!$this->isJdbcDriverValid_1($this->adminJdbcDriver))) {
            $isJdbcDriversValid = false;
            $stringBuffer->append_1($this->getJdbcDriverValidationInfo_1($this->getAdminJdbcDriver_0()));
        }
        $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
        if ((!$stringValidationUtil->isValidRequired_3($this->adminDbUserName, self::$MIN, self::$MAX))) {
            $stringBuffer->append_1((((('Admin username should be < ' . (self::$MAX)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->adminDbPassword, self::$MINPASSWORD, self::$MAX))) {
            $stringBuffer->append_1((((('Admin password should be < ' . (self::$MAX)) . ' and > ') . (self::$MINPASSWORD)) . ' characters in length.<br />'));
        }
        if ((!$isJdbcDriversValid)) {
            $stringBuffer->append_1(\org\allbinary\business\installer\InitializerData::getInstance_0()->getJdbcDriverSolutionInfo_0());
        }
        return $stringBuffer->toString_0();
    }
    public function createUsers_0(): bool {
        try {
            $this->initDb->addUsers_0();
            return true;
        } catch (\Throwable $jxN75186) {
            $jcN75186 = \JR::caught($jxN75186);
            if (($jcN75186 is \java\lang\Exception)) {
                $e = $jcN75186;
            $this->logUtil->put_4('Unable to Create Users', $this, 'createUsers()', $e);
            return false;
            } else {
                throw $jxN75186;
            }
        }
    }
    public function createDatabases_0(): bool {
        try {
            $this->initDb->addDatabases_0();
            return true;
        } catch (\Throwable $jxN75343) {
            $jcN75343 = \JR::caught($jxN75343);
            if (($jcN75343 is \java\lang\Exception)) {
                $e = $jcN75343;
            $this->logUtil->put_4('Unable to Create Databases', $this, 'createDatabases()', $e);
            return false;
            } else {
                throw $jxN75343;
            }
        }
    }
    public function createTables_0(): bool {
        try {
            $this->initDb->addTables_0();
            return true;
        } catch (\Throwable $jxN75496) {
            $jcN75496 = \JR::caught($jxN75496);
            if (($jcN75496 is \java\lang\Exception)) {
                $e = $jcN75496;
            $this->logUtil->put_4('Unable to Create Tables', $this, 'createTables()', $e);
            return false;
            } else {
                throw $jxN75496;
            }
        }
    }
    public function getAdminDbUserName_0(): dynamic {
        return $this->adminDbUserName;
    }
    public function setAdminDbUserName_1(dynamic $adminDbUserName): void {
        $this->adminDbUserName = $adminDbUserName;
    }
    public function getAdminDbPassword_0(): dynamic {
        return $this->adminDbPassword;
    }
    public function setAdminDbPassword_1(dynamic $adminDbPassword): void {
        $this->adminDbPassword = $adminDbPassword;
    }
    public function getAdminJdbcDriver_0(): dynamic {
        return $this->adminJdbcDriver;
    }
    public function setAdminJdbcDriver_1(dynamic $adminJdbcDriver): void {
        $this->adminJdbcDriver = $adminJdbcDriver;
    }
    public function getAdminSchema_0(): dynamic {
        return $this->adminSchema;
    }
    public function setAdminSchema_1(dynamic $adminSchema): void {
        $this->adminSchema = $adminSchema;
    }
    public function getAdminServer_0(): dynamic {
        return $this->adminServer;
    }
    public function setAdminServer_1(dynamic $adminServer): void {
        $this->adminServer = $adminServer;
    }
    public function getAdminPort_0(): dynamic {
        return $this->adminPort;
    }
    public function setAdminPort_1(dynamic $adminPort): void {
        $this->adminPort = $adminPort;
    }
    public function jinit_InitializerDatabase_2(dynamic $a1, dynamic $a2): this {
        if (\JR::isA($a1, 'AbeClientInformationInterface') && \JR::isA($a2, 'Map')) {
            return $this->jinit_InitializerDatabase_2_AbeClientInformationInterface_Map($a1, $a2);
        }
        if (\JR::isA($a1, 'AbeClientInformationInterface') && \JR::isA($a2, 'HashMap')) {
            return $this->jinit_InitializerDatabase_2_AbeClientInformationInterface_HashMap($a1, $a2);
        }
        return $this->jinit_InitializerDatabase_2_AbeClientInformationInterface_Map($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_InitializerDatabase(): void {
    \org\allbinary\business\installer\InitializerDatabase::jclinit();
}

