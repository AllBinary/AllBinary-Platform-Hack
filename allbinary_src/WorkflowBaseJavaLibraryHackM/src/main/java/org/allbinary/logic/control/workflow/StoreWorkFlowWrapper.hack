// Generated Code Do Not Modify
namespace org\allbinary\logic\control\workflow;

class StoreWorkFlowWrapper extends \org\allbinary\logic\control\workflow\WorkFlowWrapper {
    public dynamic $logUtil = null;
    public static bool $jci_StoreWorkFlowWrapper = false;

    public static function jclinit(): void {
        if (self::$jci_StoreWorkFlowWrapper) {
            return;
        }
        self::$jci_StoreWorkFlowWrapper = true;
    }

    public function initFields_StoreWorkFlowWrapper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreWorkFlowWrapper_1(dynamic $anyType): this {
        $this->jinit_WorkFlowWrapper_1($anyType);
        $this->initFields_StoreWorkFlowWrapper();
        return $this;
    }
    public function getStoreName_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->getWorkFlowObject_0());
            $method = $helperClass->getMethod_2('getStoreName', null);
            $result = $method->invoke_2($this->getWorkFlowObject_0(), null);
            return $result;
        } catch (\Throwable $jxN69363) {
            $jcN69363 = \JR::caught($jxN69363);
            if (($jcN69363 is \java\lang\Exception)) {
                $e = $jcN69363;
            $error = 'Reflection Exception';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getStoreName()', $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($error));
            } else {
                throw $jxN69363;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreWorkFlowWrapper(): void {
    \org\allbinary\logic\control\workflow\StoreWorkFlowWrapper::jclinit();
}

