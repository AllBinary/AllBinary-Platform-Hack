// Generated Code Do Not Modify
namespace admin\taghelpers;

class WorkFlowRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $workFlowInterface = null;
    public static bool $jci_WorkFlowRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowRequestHelper) {
            return;
        }
        self::$jci_WorkFlowRequestHelper = true;
    }

    public function initFields_WorkFlowRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_WorkFlowRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_WorkFlowRequestHelper();
        $this->workFlowInterface = \org\allbinary\logic\control\workflow\NewWorkFlowFactory::getInstance_0()->getInstance_3($this->abeClientInformation, $hashMap, $pageContext);
        return $this;
    }
    public function delete_0(): dynamic {
        try {
            $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
            \org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->delete_2($this->workFlowInterface->getName_0(), $stringUtil->EMPTY_STRING);
            $success = (((('Successfully Removed the workflow with ' . \JR::s(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME)) . '= ') . \JR::s($this->workFlowInterface->getName_0())) . ' from ');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN70503) {
            $jcN70503 = \JR::caught($jxN70503);
            if (($jcN70503 is \java\lang\Exception)) {
                $e = $jcN70503;
            try {
                $error = (((('Failed to remove workflow with ' . \JR::s(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME)) . '= ') . \JR::s($this->workFlowInterface->getName_0())) . ' from ');
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                    $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
                }
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($e));
            } catch (\Throwable $jxN70872) {
                $jcN70872 = \JR::caught($jxN70872);
                if (($jcN70872 is \java\lang\Exception)) {
                    $e2 = $jcN70872;
                $error = 'Failed to get data from workflowinterface to set error string';
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                    $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e2);
                }
                return $error;
                } else {
                    throw $jxN70872;
                }
            }
            } else {
                throw $jxN70503;
            }
        }
    }
    public function insert_0(): dynamic {
        try {
            $success = 'New User Successfully added to the Users Table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'add()');
            }
            return $success;
        } catch (\Throwable $jxN71398) {
            $jcN71398 = \JR::caught($jxN71398);
            if (($jcN71398 is \java\lang\Exception)) {
                $e = $jcN71398;
            $error = 'Failed to add User';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'add()', $e);
            }
            return $error;
            } else {
                throw $jxN71398;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'Updated WorkFlow Successfully';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN71786) {
            $jcN71786 = \JR::caught($jxN71786);
            if (($jcN71786 is \java\lang\Exception)) {
                $e = $jcN71786;
            $error = 'Failed to update WorkFlow';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN71786;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowRequestHelper(): void {
    \admin\taghelpers\WorkFlowRequestHelper::jclinit();
}

