// Generated Code Do Not Modify
namespace admin\taghelpers;

class AdminConfigurationHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public static bool $jci_AdminConfigurationHelper = false;

    public static function jclinit(): void {
        if (self::$jci_AdminConfigurationHelper) {
            return;
        }
        self::$jci_AdminConfigurationHelper = true;
    }

    public function initFields_AdminConfigurationHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AdminConfigurationHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_AdminConfigurationHelper();
        return $this;
    }
    public function create_0(): dynamic {
        try {
            $success = 'No Imp';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN68312) {
            $jcN68312 = \JR::caught($jxN68312);
            if (($jcN68312 is \java\lang\Exception)) {
                $e = $jcN68312;
            $error = 'Failed to create table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN68312;
            }
        }
    }
    public function drop_0(): dynamic {
        try {
            $success = 'No Imp';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN68696) {
            $jcN68696 = \JR::caught($jxN68696);
            if (($jcN68696 is \java\lang\Exception)) {
                $e = $jcN68696;
            $error = 'Failed to drop table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN68696;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'No Imp';
            return $success;
        } catch (\Throwable $jxN69110) {
            $jcN69110 = \JR::caught($jxN69110);
            if (($jcN69110 is \java\lang\Exception)) {
                $e = $jcN69110;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN69110;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $success;
        } catch (\Throwable $jxN69391) {
            $jcN69391 = \JR::caught($jxN69391);
            if (($jcN69391 is \java\lang\Exception)) {
                $e = $jcN69391;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN69391;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminConfigurationHelper(): void {
    \admin\taghelpers\AdminConfigurationHelper::jclinit();
}

