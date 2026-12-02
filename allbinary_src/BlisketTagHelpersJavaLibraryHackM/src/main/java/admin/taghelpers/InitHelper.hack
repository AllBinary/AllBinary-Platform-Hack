// Generated Code Do Not Modify
namespace admin\taghelpers;

class InitHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public static bool $jci_InitHelper = false;

    public static function jclinit(): void {
        if (self::$jci_InitHelper) {
            return;
        }
        self::$jci_InitHelper = true;
    }

    public function initFields_InitHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InitHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_InitHelper();
        return $this;
    }
    public function drop_0(): dynamic {
        try {
            if ((new \org\allbinary\business\init\InitInfoEntity())->jinit_InitInfoEntity_0()->dropTable_0()) {
                return 'Table Dropped Successfully';
            } else {
                return 'Failed To Drop Table';
            }
        } catch (\Throwable $jxN70745) {
            $jcN70745 = \JR::caught($jxN70745);
            if (($jcN70745 is \java\lang\Exception)) {
                $e = $jcN70745;
            $error = 'Failed to drop log table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN70745;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            return (new \org\allbinary\business\init\InitInfoEntity())->jinit_InitInfoEntity_0()->createTable_0();
        } catch (\Throwable $jxN71038) {
            $jcN71038 = \JR::caught($jxN71038);
            if (($jcN71038 is \java\lang\Exception)) {
                $e = $jcN71038;
            $error = 'Failed to create new log table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN71038;
            }
        }
    }
    public function view_0(): dynamic {
        try {
            $success = 'Fix Me';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'view()');
            }
            return $success;
        } catch (\Throwable $jxN71300) {
            $jcN71300 = \JR::caught($jxN71300);
            if (($jcN71300 is \java\lang\Exception)) {
                $e = $jcN71300;
            $error = 'Failed to view Log table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            return $error;
            } else {
                throw $jxN71300;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = 'Fix Me';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN71688) {
            $jcN71688 = \JR::caught($jxN71688);
            if (($jcN71688 is \java\lang\Exception)) {
                $e = $jcN71688;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN71688;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = 'Fix Me';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN72107) {
            $jcN72107 = \JR::caught($jxN72107);
            if (($jcN72107 is \java\lang\Exception)) {
                $e = $jcN72107;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN72107;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InitHelper(): void {
    \admin\taghelpers\InitHelper::jclinit();
}

