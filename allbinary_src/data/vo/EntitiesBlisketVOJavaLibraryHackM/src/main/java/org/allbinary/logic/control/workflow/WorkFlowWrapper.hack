// Generated Code Do Not Modify
namespace org\allbinary\logic\control\workflow;

class WorkFlowWrapper extends \java\lang\Object_ implements \org\allbinary\logic\control\workflow\WorkFlowInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $anyType = null;
    public static bool $jci_WorkFlowWrapper = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowWrapper) {
            return;
        }
        self::$jci_WorkFlowWrapper = true;
    }

    public function initFields_WorkFlowWrapper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_WorkFlowWrapper_1(dynamic $anyType): this {
        $this->jinit_Object_0();
        $this->initFields_WorkFlowWrapper();
        $this->anyType = $anyType;
        return $this;
    }
    public function getWorkFlowObject_0(): dynamic {
        return $this->anyType;
    }
    public function getName_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->anyType);
            $method = $helperClass->getMethod_2('getName', null);
            $result = $method->invoke_2($this->anyType, null);
            return $result;
        } catch (\Throwable $jxN69479) {
            $jcN69479 = \JR::caught($jxN69479);
            if (($jcN69479 is \java\lang\Exception)) {
                $e = $jcN69479;
            $error = 'Reflection Exception';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getName()', $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($error));
            } else {
                throw $jxN69479;
            }
        }
    }
    public function getStoreName_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->anyType);
            $method = $helperClass->getMethod_2('getStoreName', null);
            $result = $method->invoke_2($this->anyType, null);
            return $result;
        } catch (\Throwable $jxN69926) {
            $jcN69926 = \JR::caught($jxN69926);
            if (($jcN69926 is \java\lang\Exception)) {
                $e = $jcN69926;
            $error = 'Reflection Exception';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getStoreName()', $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($error));
            } else {
                throw $jxN69926;
            }
        }
    }
    public function process_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->anyType);
            $method = $helperClass->getMethod_2($this->commonStrings->PROCESS, null);
            $result = $method->invoke_2($this->anyType, null);
            return $result;
        } catch (\Throwable $jxN70373) {
            $jcN70373 = \JR::caught($jxN70373);
            if (($jcN70373 is \java\lang\Exception)) {
                $e = $jcN70373;
            $error = 'Reflection Exception';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($error));
            } else {
                throw $jxN70373;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowWrapper(): void {
    \org\allbinary\logic\control\workflow\WorkFlowWrapper::jclinit();
}

