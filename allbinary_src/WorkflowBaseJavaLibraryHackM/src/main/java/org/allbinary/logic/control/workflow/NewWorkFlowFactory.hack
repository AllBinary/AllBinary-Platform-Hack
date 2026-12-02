// Generated Code Do Not Modify
namespace org\allbinary\logic\control\workflow;

class NewWorkFlowFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_NewWorkFlowFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NewWorkFlowFactory) {
            return;
        }
        self::$jci_NewWorkFlowFactory = true;
        self::$instance = (new \org\allbinary\logic\control\workflow\NewWorkFlowFactory())->jinit_NewWorkFlowFactory_0();
    }

    public function initFields_NewWorkFlowFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_NewWorkFlowFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NewWorkFlowFactory();
        return $this;
    }
    public function getInstance_3(dynamic $abeClientInformation, dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            $className = $hashMap->get_1(\org\allbinary\business\DynamicObjectData::$NAME);
            $params = \JR::newArray(2, null);
            $classes = \JR::newArray(2, null);
            $classes->a[0] = \JR::getClass($hashMap);
            $classes->a[1] = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params->a[0] = $hashMap;
            $params->a[1] = $pageContext;
            $anyType = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_4($abeClientInformation, $className, $classes, $params);
            return (new \org\allbinary\logic\control\workflow\WorkFlowWrapper())->jinit_WorkFlowWrapper_1($anyType);
        } catch (\Throwable $jxN69811) {
            $jcN69811 = \JR::caught($jxN69811);
            if (($jcN69811 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN69811;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getInstance(HashMap)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN69811 is \java\lang\Exception)) {
                $e = $jcN69811;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getInstance(HashMap)', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69811;
            }
        }
    }
    public function getInstance_2(dynamic $abeClientInformation, dynamic $className): dynamic {
        try {
            $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
            if ((($className !== null) && (\JS::compareTo_1($className, $stringUtil->EMPTY_STRING) != 0))) {
                $anyType = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_4($abeClientInformation, $className, null, null);
                return (new \org\allbinary\logic\control\workflow\WorkFlowWrapper())->jinit_WorkFlowWrapper_1($anyType);
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No WorkFlow ClassName'));
            }
        } catch (\Throwable $jxN70920) {
            $jcN70920 = \JR::caught($jxN70920);
            if (($jcN70920 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70920;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else if (($jcN70920 is \java\lang\Exception)) {
                $e = $jcN70920;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70920;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_NewWorkFlowFactory(): void {
    \org\allbinary\logic\control\workflow\NewWorkFlowFactory::jclinit();
}

