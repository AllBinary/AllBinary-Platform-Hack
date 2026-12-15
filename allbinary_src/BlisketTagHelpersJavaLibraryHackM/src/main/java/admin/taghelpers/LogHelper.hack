// Generated Code Do Not Modify
namespace admin\taghelpers;

class LogHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $portion = null;
    public static bool $jci_LogHelper = false;

    public static function jclinit(): void {
        if (self::$jci_LogHelper) {
            return;
        }
        self::$jci_LogHelper = true;
    }

    public function initFields_LogHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_LogHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_LogHelper();
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function drop_0(): dynamic {
        try {
            return \org\allbinary\data\tables\log\LogTableEntityFactory::getInstance_0()->getLogTableEntityInstance_0()->dropTable_0();
        } catch (\Throwable $jxN71855) {
            $jcN71855 = \JR::caught($jxN71855);
            if (($jcN71855 is \java\lang\Exception)) {
                $e = $jcN71855;
            $error = 'Failed to drop log table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN71855;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            return \org\allbinary\data\tables\log\LogTableEntityFactory::getInstance_0()->getLogTableEntityInstance_0()->createTable_0();
        } catch (\Throwable $jxN72144) {
            $jcN72144 = \JR::caught($jxN72144);
            if (($jcN72144 is \java\lang\Exception)) {
                $e = $jcN72144;
            $error = 'Failed to create new log table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN72144;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $logTableEntity = \org\allbinary\data\tables\log\LogTableEntityFactory::getInstance_0()->getLogTableEntityInstance_0();
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2($logTableEntity, $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN72418) {
            $jcN72418 = \JR::caught($jxN72418);
            if (($jcN72418 is \java\lang\Exception)) {
                $e = $jcN72418;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN72418;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\log\LogTableEntityFactory::getInstance_0()->getLogTableEntityInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN72947) {
            $jcN72947 = \JR::caught($jxN72947);
            if (($jcN72947 is \java\lang\Exception)) {
                $e = $jcN72947;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN72947;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LogHelper(): void {
    \admin\taghelpers\LogHelper::jclinit();
}

