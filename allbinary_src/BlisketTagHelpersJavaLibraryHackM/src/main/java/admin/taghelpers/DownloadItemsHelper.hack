// Generated Code Do Not Modify
namespace admin\taghelpers;

class DownloadItemsHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $portion = null;
    public static bool $jci_DownloadItemsHelper = false;

    public static function jclinit(): void {
        if (self::$jci_DownloadItemsHelper) {
            return;
        }
        self::$jci_DownloadItemsHelper = true;
    }

    public function initFields_DownloadItemsHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_DownloadItemsHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_DownloadItemsHelper();
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function create_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0()->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN69863) {
            $jcN69863 = \JR::caught($jxN69863);
            if (($jcN69863 is \java\lang\Exception)) {
                $e = $jcN69863;
            $error = 'Failed to create table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN69863;
            }
        }
    }
    public function drop_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0()->dropTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN70275) {
            $jcN70275 = \JR::caught($jxN70275);
            if (($jcN70275 is \java\lang\Exception)) {
                $e = $jcN70275;
            $error = 'Failed to drop pricing tables';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN70275;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN70717) {
            $jcN70717 = \JR::caught($jxN70717);
            if (($jcN70717 is \java\lang\Exception)) {
                $e = $jcN70717;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN70717;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN71204) {
            $jcN71204 = \JR::caught($jxN71204);
            if (($jcN71204 is \java\lang\Exception)) {
                $e = $jcN71204;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN71204;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadItemsHelper(): void {
    \admin\taghelpers\DownloadItemsHelper::jclinit();
}

