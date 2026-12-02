// Generated Code Do Not Modify
namespace taghelpers\transform\info;

class TransformInfoHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $portion = null;
    public static bool $jci_TransformInfoHelper = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoHelper) {
            return;
        }
        self::$jci_TransformInfoHelper = true;
    }

    public function initFields_TransformInfoHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformInfoHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_TransformInfoHelper();
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function drop_0(): dynamic {
        try {
            return \org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0()->dropTable_0();
        } catch (\Throwable $jxN69893) {
            $jcN69893 = \JR::caught($jxN69893);
            if (($jcN69893 is \java\lang\Exception)) {
                $e = $jcN69893;
            $error = 'Failed to drop view info table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN69893;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            return \org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0()->createTable_0();
        } catch (\Throwable $jxN70174) {
            $jcN70174 = \JR::caught($jxN70174);
            if (($jcN70174 is \java\lang\Exception)) {
                $e = $jcN70174;
            $error = 'Failed to create view info table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN70174;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN70440) {
            $jcN70440 = \JR::caught($jxN70440);
            if (($jcN70440 is \java\lang\Exception)) {
                $e = $jcN70440;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN70440;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN70919) {
            $jcN70919 = \JR::caught($jxN70919);
            if (($jcN70919 is \java\lang\Exception)) {
                $e = $jcN70919;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN70919;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoHelper(): void {
    \taghelpers\transform\info\TransformInfoHelper::jclinit();
}

