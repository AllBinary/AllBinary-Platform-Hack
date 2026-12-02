// Generated Code Do Not Modify
namespace taghelpers;

class StoreTagWorkFlowHelper extends \admin\taghelpers\TagHelper {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $storeWorkFlowInterface = null;
    public static bool $jci_StoreTagWorkFlowHelper = false;

    public static function jclinit(): void {
        if (self::$jci_StoreTagWorkFlowHelper) {
            return;
        }
        self::$jci_StoreTagWorkFlowHelper = true;
    }

    public function initFields_StoreTagWorkFlowHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_StoreTagWorkFlowHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_StoreTagWorkFlowHelper();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
            $this->logUtil->putF_3(('Properties: ' . \JR::s($hashMap->toString_0())), $this, 'StoreTagWorkFlowHelper()');
        }
        $this->storeWorkFlowInterface = \org\allbinary\logic\control\workflow\StoreTagWorkFlowFactory::getInstance_0()->getInstance_3($this->abeClientInformation, $hashMap, $pageContext);
        return $this;
    }
    public function process_0(): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3('Process', $this, $this->commonStrings->PROCESS);
            }
            return $this->storeWorkFlowInterface->process_0();
        } catch (\Throwable $jxN69623) {
            $jcN69623 = \JR::caught($jxN69623);
            if (($jcN69623 is \java\lang\Exception)) {
                $e = $jcN69623;
            $error = 'Failed to process workflow: ';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69623;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreTagWorkFlowHelper(): void {
    \taghelpers\StoreTagWorkFlowHelper::jclinit();
}

