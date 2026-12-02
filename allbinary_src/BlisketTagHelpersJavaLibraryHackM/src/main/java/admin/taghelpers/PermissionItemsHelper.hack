// Generated Code Do Not Modify
namespace admin\taghelpers;

class PermissionItemsHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $portion = null;
    public static bool $jci_PermissionItemsHelper = false;

    public static function jclinit(): void {
        if (self::$jci_PermissionItemsHelper) {
            return;
        }
        self::$jci_PermissionItemsHelper = true;
    }

    public function initFields_PermissionItemsHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PermissionItemsHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_PermissionItemsHelper();
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function create_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory::getInstance_0()->getPermissionItemsEntityInstance_0()->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN69851) {
            $jcN69851 = \JR::caught($jxN69851);
            if (($jcN69851 is \java\lang\Exception)) {
                $e = $jcN69851;
            $error = 'Failed to create table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN69851;
            }
        }
    }
    public function drop_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory::getInstance_0()->getPermissionItemsEntityInstance_0()->dropTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN70263) {
            $jcN70263 = \JR::caught($jxN70263);
            if (($jcN70263 is \java\lang\Exception)) {
                $e = $jcN70263;
            $error = 'Failed to drop pricing tables';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN70263;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory::getInstance_0()->getPermissionItemsEntityInstance_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN70705) {
            $jcN70705 = \JR::caught($jxN70705);
            if (($jcN70705 is \java\lang\Exception)) {
                $e = $jcN70705;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN70705;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory::getInstance_0()->getPermissionItemsEntityInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN71199) {
            $jcN71199 = \JR::caught($jxN71199);
            if (($jcN71199 is \java\lang\Exception)) {
                $e = $jcN71199;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN71199;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PermissionItemsHelper(): void {
    \admin\taghelpers\PermissionItemsHelper::jclinit();
}

