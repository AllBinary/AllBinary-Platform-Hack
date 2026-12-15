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
        } catch (\Throwable $jxN69525) {
            $jcN69525 = \JR::caught($jxN69525);
            if (($jcN69525 is \java\lang\Exception)) {
                $e = $jcN69525;
            $error = 'Reflection Exception';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getName()', $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($error));
            } else {
                throw $jxN69525;
            }
        }
    }
    public function getStoreName_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->anyType);
            $method = $helperClass->getMethod_2('getStoreName', null);
            $result = $method->invoke_2($this->anyType, null);
            return $result;
        } catch (\Throwable $jxN69972) {
            $jcN69972 = \JR::caught($jxN69972);
            if (($jcN69972 is \java\lang\Exception)) {
                $e = $jcN69972;
            $error = 'Reflection Exception';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getStoreName()', $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($error));
            } else {
                throw $jxN69972;
            }
        }
    }
    public function process_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->anyType);
            $method = $helperClass->getMethod_2($this->commonStrings->PROCESS, null);
            $result = $method->invoke_2($this->anyType, null);
            return $result;
        } catch (\Throwable $jxN70419) {
            $jcN70419 = \JR::caught($jxN70419);
            if (($jcN70419 is \java\lang\Exception)) {
                $e = $jcN70419;
            $error = 'Reflection Exception';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($error));
            } else {
                throw $jxN70419;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowWrapper(): void {
    \org\allbinary\logic\control\workflow\WorkFlowWrapper::jclinit();
}

