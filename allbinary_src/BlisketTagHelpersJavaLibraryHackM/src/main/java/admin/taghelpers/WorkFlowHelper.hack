// Generated Code Do Not Modify
namespace admin\taghelpers;

class WorkFlowHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $hashMap = null;
    public dynamic $pageContext = null;
    public dynamic $portion = null;
    public static bool $jci_WorkFlowHelper = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowHelper) {
            return;
        }
        self::$jci_WorkFlowHelper = true;
    }

    public function initFields_WorkFlowHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_WorkFlowHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_WorkFlowHelper();
        $this->hashMap = $hashMap;
        $this->pageContext = $pageContext;
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function drop_0(): dynamic {
        try {
            return \org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->dropTable_0();
        } catch (\Throwable $jxN70010) {
            $jcN70010 = \JR::caught($jxN70010);
            if (($jcN70010 is \java\lang\Exception)) {
                $e = $jcN70010;
            $error = 'Failed to drop view info table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN70010;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            return \org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->createTable_0();
        } catch (\Throwable $jxN70299) {
            $jcN70299 = \JR::caught($jxN70299);
            if (($jcN70299 is \java\lang\Exception)) {
                $e = $jcN70299;
            $error = 'Failed to create workflow table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN70299;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN70573) {
            $jcN70573 = \JR::caught($jxN70573);
            if (($jcN70573 is \java\lang\Exception)) {
                $e = $jcN70573;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN70573;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN71060) {
            $jcN71060 = \JR::caught($jxN71060);
            if (($jcN71060 is \java\lang\Exception)) {
                $e = $jcN71060;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN71060;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowHelper(): void {
    \admin\taghelpers\WorkFlowHelper::jclinit();
}

