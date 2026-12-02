// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicGroupItemsHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $portion = null;
    public static bool $jci_BasicGroupItemsHelper = false;

    public static function jclinit(): void {
        if (self::$jci_BasicGroupItemsHelper) {
            return;
        }
        self::$jci_BasicGroupItemsHelper = true;
    }

    public function initFields_BasicGroupItemsHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicGroupItemsHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_BasicGroupItemsHelper();
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function create_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\commerce\inventory\item\groups\BasicGroupItemsEntityFactory::getInstance_0()->getBasicGroupItemsEntityInstance_0()->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN72022) {
            $jcN72022 = \JR::caught($jxN72022);
            if (($jcN72022 is \java\lang\Exception)) {
                $e = $jcN72022;
            $error = 'Failed to create table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN72022;
            }
        }
    }
    public function drop_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\commerce\inventory\item\groups\BasicGroupItemsEntityFactory::getInstance_0()->getBasicGroupItemsEntityInstance_0()->dropTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN72434) {
            $jcN72434 = \JR::caught($jxN72434);
            if (($jcN72434 is \java\lang\Exception)) {
                $e = $jcN72434;
            $error = 'Failed to drop pricing tables';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN72434;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $basicGroupItemsEntity = \org\allbinary\data\tables\user\commerce\inventory\item\groups\BasicGroupItemsEntityFactory::getInstance_0()->getBasicGroupItemsEntityInstance_0();
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2($basicGroupItemsEntity, $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN72876) {
            $jcN72876 = \JR::caught($jxN72876);
            if (($jcN72876 is \java\lang\Exception)) {
                $e = $jcN72876;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN72876;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\user\commerce\inventory\item\groups\BasicGroupItemsEntityFactory::getInstance_0()->getBasicGroupItemsEntityInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN73405) {
            $jcN73405 = \JR::caught($jxN73405);
            if (($jcN73405 is \java\lang\Exception)) {
                $e = $jcN73405;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN73405;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGroupItemsHelper(): void {
    \admin\taghelpers\BasicGroupItemsHelper::jclinit();
}

