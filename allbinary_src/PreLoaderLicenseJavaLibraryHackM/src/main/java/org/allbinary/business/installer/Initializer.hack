// Generated Code Do Not Modify
namespace org\allbinary\business\installer;

class Initializer extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $userJdbcDriver = null;
    public dynamic $userName = null;
    public dynamic $userUserName = null;
    public dynamic $userPassword = null;
    public dynamic $userSchema = null;
    public dynamic $userServer = null;
    public dynamic $userPort = null;
    public dynamic $historyJdbcDriver = null;
    public dynamic $historyName = null;
    public dynamic $historyUserName = null;
    public dynamic $historyPassword = null;
    public dynamic $historySchema = null;
    public dynamic $historyServer = null;
    public dynamic $historyPort = null;
    public dynamic $logJdbcDriver = null;
    public dynamic $logName = null;
    public dynamic $logUserName = null;
    public dynamic $logPassword = null;
    public dynamic $logSchema = null;
    public dynamic $logServer = null;
    public dynamic $logPort = null;
    public dynamic $inventoryJdbcDriver = null;
    public dynamic $inventoryName = null;
    public dynamic $inventoryUserName = null;
    public dynamic $inventoryPassword = null;
    public dynamic $inventorySchema = null;
    public dynamic $inventoryServer = null;
    public dynamic $inventoryPort = null;
    public dynamic $staticPagesJdbcDriver = null;
    public dynamic $staticPagesName = null;
    public dynamic $staticPagesUserName = null;
    public dynamic $staticPagesPassword = null;
    public dynamic $staticPagesSchema = null;
    public dynamic $staticPagesServer = null;
    public dynamic $staticPagesPort = null;
    public static bool $jci_Initializer = false;
    public static int $MAXDB = 30;
    public static int $MAX = 16;
    public static int $MIN = 4;
    public static int $MINPASSWORD = 0;

    public static function jclinit(): void {
        if (self::$jci_Initializer) {
            return;
        }
        self::$jci_Initializer = true;
    }

    public function initFields_Initializer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_Initializer_1_Map(dynamic $map): this {
        $this->jinit_Object_0();
        $this->initFields_Initializer();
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
        $this->getFormData_1($hashMap);
        return $this;
    }
    public function jinit_Initializer_1_HashMap(dynamic $initHashMap): this {
        $this->jinit_Object_0();
        $this->initFields_Initializer();
        $this->getFormData_1($initHashMap);
        return $this;
    }
    public function getFormData_1(dynamic $hashMap): void {
        try {
            $initializerData = \org\allbinary\business\installer\InitializerData::getInstance_0();
            $this->userJdbcDriver = $hashMap->get_1($initializerData->CUSTOMERJDBCDRIVER);
            $this->userName = $hashMap->get_1($initializerData->CUSTOMERNAME);
            $this->userUserName = $hashMap->get_1($initializerData->CUSTOMERUSERNAME);
            $this->userPassword = $hashMap->get_1($initializerData->CUSTOMERPASSWORD);
            $this->userSchema = $hashMap->get_1($initializerData->CUSTOMERSCHEMA);
            $this->userServer = $hashMap->get_1($initializerData->CUSTOMERSERVER);
            $this->userPort = $hashMap->get_1($initializerData->CUSTOMERPORT);
            $this->historyJdbcDriver = $hashMap->get_1($initializerData->HISTORYJDBCDRIVER);
            $this->historyName = $hashMap->get_1($initializerData->HISTORYNAME);
            $this->historyUserName = $hashMap->get_1($initializerData->HISTORYUSERNAME);
            $this->historyPassword = $hashMap->get_1($initializerData->HISTORYPASSWORD);
            $this->historySchema = $hashMap->get_1($initializerData->HISTORYSCHEMA);
            $this->historyServer = $hashMap->get_1($initializerData->HISTORYSERVER);
            $this->historyPort = $hashMap->get_1($initializerData->HISTORYPORT);
            $this->logJdbcDriver = $hashMap->get_1($initializerData->LOGJDBCDRIVER);
            $this->logName = $hashMap->get_1($initializerData->LOGNAME);
            $this->logUserName = $hashMap->get_1($initializerData->LOGUSERNAME);
            $this->logPassword = $hashMap->get_1($initializerData->LOGPASSWORD);
            $this->logSchema = $hashMap->get_1($initializerData->LOGSCHEMA);
            $this->logServer = $hashMap->get_1($initializerData->LOGSERVER);
            $this->logPort = $hashMap->get_1($initializerData->LOGPORT);
            $this->inventoryJdbcDriver = $hashMap->get_1($initializerData->INVENTORYJDBCDRIVER);
            $this->inventoryName = $hashMap->get_1($initializerData->INVENTORYNAME);
            $this->inventoryUserName = $hashMap->get_1($initializerData->INVENTORYUSERNAME);
            $this->inventoryPassword = $hashMap->get_1($initializerData->INVENTORYPASSWORD);
            $this->inventorySchema = $hashMap->get_1($initializerData->INVENTORYSCHEMA);
            $this->inventoryServer = $hashMap->get_1($initializerData->INVENTORYSERVER);
            $this->inventoryPort = $hashMap->get_1($initializerData->INVENTORYPORT);
            $this->staticPagesJdbcDriver = $hashMap->get_1($initializerData->STATICPAGESJDBCDRIVER);
            $this->staticPagesName = $hashMap->get_1($initializerData->STATICPAGESNAME);
            $this->staticPagesUserName = $hashMap->get_1($initializerData->STATICPAGESUSERNAME);
            $this->staticPagesPassword = $hashMap->get_1($initializerData->STATICPAGESPASSWORD);
            $this->staticPagesSchema = $hashMap->get_1($initializerData->STATICPAGESSCHEMA);
            $this->staticPagesServer = $hashMap->get_1($initializerData->STATICPAGESSERVER);
            $this->staticPagesPort = $hashMap->get_1($initializerData->STATICPAGESPORT);
        } catch (\Throwable $jxN73581) {
            $jcN73581 = \JR::caught($jxN73581);
            if (($jcN73581 is \java\lang\Exception)) {
                $e = $jcN73581;
            $this->logUtil->put_4('Unable to get form data', $this, 'getFormData()', $e);
            } else {
                throw $jxN73581;
            }
        }
    }
    public function isJdbcDriverValid_1(dynamic $jdbcDriverClassPathString): bool {
        try {
            \java\lang\Class_::forName_1($jdbcDriverClassPathString)->newInstance_0();
            return true;
        } catch (\Throwable $jxN76102) {
            $jcN76102 = \JR::caught($jxN76102);
            if (($jcN76102 is \java\lang\Exception)) {
                $e = $jcN76102;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN76102;
            }
        }
    }
    public function isValid_0(): bool {
        $isValid = true;
        if ((!$this->isJdbcDriverValid_1($this->userJdbcDriver))) {
            $isValid = false;
        }
        $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
        if ((!$stringValidationUtil->isValidRequired_3($this->userName, self::$MIN, self::$MAXDB))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->userUserName, self::$MIN, self::$MAX))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->userPassword, self::$MINPASSWORD, self::$MAX))) {
            $isValid = false;
        }
        if ((!$this->isJdbcDriverValid_1($this->historyJdbcDriver))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->historyName, self::$MIN, self::$MAXDB))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->historyUserName, self::$MIN, self::$MAX))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->historyPassword, self::$MINPASSWORD, self::$MAX))) {
            $isValid = false;
        }
        if ((!$this->isJdbcDriverValid_1($this->logJdbcDriver))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->logName, self::$MIN, self::$MAXDB))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->logUserName, self::$MIN, self::$MAX))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->logPassword, self::$MINPASSWORD, self::$MAX))) {
            $isValid = false;
        }
        if ((!$this->isJdbcDriverValid_1($this->inventoryJdbcDriver))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->inventoryName, self::$MIN, self::$MAXDB))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->inventoryUserName, self::$MIN, self::$MAX))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->inventoryPassword, self::$MINPASSWORD, self::$MAX))) {
            $isValid = false;
        }
        if ((!$this->isJdbcDriverValid_1($this->staticPagesJdbcDriver))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->staticPagesName, self::$MIN, self::$MAXDB))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->staticPagesUserName, self::$MIN, self::$MAX))) {
            $isValid = false;
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->staticPagesPassword, self::$MINPASSWORD, self::$MAX))) {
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
    public function getJdbcDriverSolutionInfo_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>');
        $stringBuffer->append_1('1. A JDBC driver you specified is not in your classpath.<br/>');
        $stringBuffer->append_1('Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>');
        $stringBuffer->append_1('Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>');
        $stringBuffer->append_1('Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>');
        $stringBuffer->append_1('2. The JDBC driver you specified does not exit.<br/>');
        $stringBuffer->append_1('Solution: Get a JDBC driver. <br/>');
        $stringBuffer->append_1('3. The JDBC driver you specified is not valid.<br/>');
        $stringBuffer->append_1('Solution: Use a valid JDBC driver.<p/>');
        return $stringBuffer->toString_0();
    }
    public function getInvalidInfo_0(): dynamic {
        $isJdbcDriversValid = true;
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        if ((!$this->isJdbcDriverValid_1($this->userJdbcDriver))) {
            $isJdbcDriversValid = false;
            $stringBuffer->append_1($this->getJdbcDriverValidationInfo_1($this->userJdbcDriver));
        }
        $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
        if ((!$stringValidationUtil->isValidRequired_3($this->userName, self::$MIN, self::$MAXDB))) {
            $stringBuffer->append_1((((('User db name should be < ' . (self::$MAXDB)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->userUserName, self::$MIN, self::$MAX))) {
            $stringBuffer->append_1((((('User db username should be < ' . (self::$MAX)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->userPassword, self::$MINPASSWORD, self::$MAX))) {
            $stringBuffer->append_1((((('User DB password should be < ' . (self::$MAX)) . ' and > ') . (self::$MINPASSWORD)) . ' characters in length.<br />'));
        }
        if ((!$this->isJdbcDriverValid_1($this->historyJdbcDriver))) {
            $isJdbcDriversValid = false;
            $stringBuffer->append_1($this->getJdbcDriverValidationInfo_1($this->historyJdbcDriver));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->historyName, self::$MIN, self::$MAXDB))) {
            $stringBuffer->append_1((((('History db should be < ' . (self::$MAXDB)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->historyUserName, self::$MIN, self::$MAX))) {
            $stringBuffer->append_1((((('History db username should be < ' . (self::$MAX)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->historyPassword, self::$MINPASSWORD, self::$MAX))) {
            $stringBuffer->append_1((((('History db password should be < ' . (self::$MAX)) . ' and > ') . (self::$MINPASSWORD)) . ' characters in length.<br />'));
        }
        if ((!$this->isJdbcDriverValid_1($this->logJdbcDriver))) {
            $isJdbcDriversValid = false;
            $stringBuffer->append_1($this->getJdbcDriverValidationInfo_1($this->logJdbcDriver));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->logName, self::$MIN, self::$MAXDB))) {
            $stringBuffer->append_1((((('Log db should be < ' . (self::$MAXDB)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->logUserName, self::$MIN, self::$MAX))) {
            $stringBuffer->append_1((((('Log db username should be < ' . (self::$MAX)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->logPassword, self::$MINPASSWORD, self::$MAX))) {
            $stringBuffer->append_1((((('Log db password should be < ' . (self::$MAX)) . ' and > ') . (self::$MINPASSWORD)) . ' characters in length.<br />'));
        }
        if ((!$this->isJdbcDriverValid_1($this->inventoryJdbcDriver))) {
            $isJdbcDriversValid = false;
            $stringBuffer->append_1($this->getJdbcDriverValidationInfo_1($this->inventoryJdbcDriver));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->inventoryName, self::$MIN, self::$MAXDB))) {
            $stringBuffer->append_1((((('Inventory db should be < ' . (self::$MAXDB)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->inventoryUserName, self::$MIN, self::$MAX))) {
            $stringBuffer->append_1((((('Inventory db username should be < ' . (self::$MAX)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->inventoryPassword, self::$MINPASSWORD, self::$MAX))) {
            $stringBuffer->append_1((((('Inventory DB password should be < ' . (self::$MAX)) . ' and > ') . (self::$MINPASSWORD)) . ' characters in length.<br />'));
        }
        if ((!$this->isJdbcDriverValid_1($this->staticPagesJdbcDriver))) {
            $isJdbcDriversValid = false;
            $stringBuffer->append_1($this->getJdbcDriverValidationInfo_1($this->staticPagesJdbcDriver));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->staticPagesName, self::$MIN, self::$MAXDB))) {
            $stringBuffer->append_1((((('Static Pages db should be < ' . (self::$MAXDB)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidRequired_3($this->staticPagesUserName, self::$MIN, self::$MAX))) {
            $stringBuffer->append_1((((('Static Pages db username should be < ' . (self::$MAX)) . ' and > ') . (self::$MIN)) . ' characters in length.<br />'));
        }
        if ((!$stringValidationUtil->isValidNotRequired_3($this->staticPagesPassword, self::$MINPASSWORD, self::$MAX))) {
            $stringBuffer->append_1((((('Static Pages DB password should be < ' . (self::$MAX)) . ' and > ') . (self::$MINPASSWORD)) . ' characters in length.<br />'));
        }
        if ((!$isJdbcDriversValid)) {
            $stringBuffer->append_1($this->getJdbcDriverSolutionInfo_0());
        }
        return $stringBuffer->toString_0();
    }
    public function set_0(): void {
        $this->logUtil->putF_3('Creating DB connection files', $this, 'set()');
        $userDbInitInfo = (new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_1(false);
        $userDbInitInfo->setJdbcDriver_1($this->userJdbcDriver);
        $userDbInitInfo->setName_1($this->userName);
        $userDbInitInfo->setUserName_1($this->userUserName);
        $userDbInitInfo->setPassword_1($this->userPassword);
        $userDbInitInfo->setSchema_1($this->userSchema);
        $userDbInitInfo->setServer_1($this->userServer);
        $userDbInitInfo->setPort_1($this->userPort);
        $userDbInitInfo->setHasRead_1(true);
        $userDbInitInfo->write_0();
        $historyDbInitInfo = (new \org\allbinary\business\init\db\HistoryDbInitInfo())->jinit_HistoryDbInitInfo_1(false);
        $historyDbInitInfo->setJdbcDriver_1($this->historyJdbcDriver);
        $historyDbInitInfo->setName_1($this->historyName);
        $historyDbInitInfo->setUserName_1($this->historyUserName);
        $historyDbInitInfo->setPassword_1($this->historyPassword);
        $historyDbInitInfo->setSchema_1($this->historySchema);
        $historyDbInitInfo->setServer_1($this->historyServer);
        $historyDbInitInfo->setPort_1($this->historyPort);
        $historyDbInitInfo->setHasRead_1(true);
        $historyDbInitInfo->write_0();
        $logDbInitInfo = (new \org\allbinary\business\init\db\LogDbInitInfo())->jinit_LogDbInitInfo_1(false);
        $logDbInitInfo->setJdbcDriver_1($this->logJdbcDriver);
        $logDbInitInfo->setName_1($this->logName);
        $logDbInitInfo->setUserName_1($this->logUserName);
        $logDbInitInfo->setPassword_1($this->logPassword);
        $logDbInitInfo->setSchema_1($this->logSchema);
        $logDbInitInfo->setServer_1($this->logServer);
        $logDbInitInfo->setPort_1($this->logPort);
        $logDbInitInfo->setHasRead_1(true);
        $logDbInitInfo->write_0();
        $staticPagesDbInitInfo = (new \org\allbinary\business\init\db\StaticPagesDbInitInfo())->jinit_StaticPagesDbInitInfo_1(false);
        $staticPagesDbInitInfo->setJdbcDriver_1($this->staticPagesJdbcDriver);
        $staticPagesDbInitInfo->setName_1($this->staticPagesName);
        $staticPagesDbInitInfo->setUserName_1($this->staticPagesUserName);
        $staticPagesDbInitInfo->setPassword_1($this->staticPagesPassword);
        $staticPagesDbInitInfo->setSchema_1($this->staticPagesSchema);
        $staticPagesDbInitInfo->setServer_1($this->staticPagesServer);
        $staticPagesDbInitInfo->setPort_1($this->staticPagesPort);
        $staticPagesDbInitInfo->setHasRead_1(true);
        $staticPagesDbInitInfo->write_0();
        $inventoryDbInitInfo = (new \org\allbinary\business\init\db\InventoryDbInitInfo())->jinit_InventoryDbInitInfo_1(false);
        $inventoryDbInitInfo->setJdbcDriver_1($this->inventoryJdbcDriver);
        $inventoryDbInitInfo->setName_1($this->inventoryName);
        $inventoryDbInitInfo->setUserName_1($this->inventoryUserName);
        $inventoryDbInitInfo->setPassword_1($this->inventoryPassword);
        $inventoryDbInitInfo->setSchema_1($this->inventorySchema);
        $inventoryDbInitInfo->setServer_1($this->inventoryServer);
        $inventoryDbInitInfo->setPort_1($this->inventoryPort);
        $inventoryDbInitInfo->setHasRead_1(true);
        $inventoryDbInitInfo->write_0();
        $this->logUtil->putF_3('Created DB connection files', $this, 'set()');
    }
    public function jinit_Initializer_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Map') || $a1 === null)) {
            return $this->jinit_Initializer_1_Map($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_Initializer_1_HashMap($a1);
        }
        return $this->jinit_Initializer_1_Map($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_Initializer(): void {
    \org\allbinary\business\installer\Initializer::jclinit();
}

