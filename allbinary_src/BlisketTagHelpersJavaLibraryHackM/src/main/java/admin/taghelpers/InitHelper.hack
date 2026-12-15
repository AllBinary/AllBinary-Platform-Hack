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
        } catch (\Throwable $jxN70788) {
            $jcN70788 = \JR::caught($jxN70788);
            if (($jcN70788 is \java\lang\Exception)) {
                $e = $jcN70788;
            $error = 'Failed to drop log table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN70788;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            return (new \org\allbinary\business\init\InitInfoEntity())->jinit_InitInfoEntity_0()->createTable_0();
        } catch (\Throwable $jxN71081) {
            $jcN71081 = \JR::caught($jxN71081);
            if (($jcN71081 is \java\lang\Exception)) {
                $e = $jcN71081;
            $error = 'Failed to create new log table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN71081;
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
        } catch (\Throwable $jxN71343) {
            $jcN71343 = \JR::caught($jxN71343);
            if (($jcN71343 is \java\lang\Exception)) {
                $e = $jcN71343;
            $error = 'Failed to view Log table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            return $error;
            } else {
                throw $jxN71343;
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
        } catch (\Throwable $jxN71731) {
            $jcN71731 = \JR::caught($jxN71731);
            if (($jcN71731 is \java\lang\Exception)) {
                $e = $jcN71731;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN71731;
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
        } catch (\Throwable $jxN72150) {
            $jcN72150 = \JR::caught($jxN72150);
            if (($jcN72150 is \java\lang\Exception)) {
                $e = $jcN72150;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN72150;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InitHelper(): void {
    \admin\taghelpers\InitHelper::jclinit();
}

