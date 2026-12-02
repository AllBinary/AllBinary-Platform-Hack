// Generated Code Do Not Modify
namespace org\allbinary\logic\control\workflow;

class DbWorkFlowFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_DbWorkFlowFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DbWorkFlowFactory) {
            return;
        }
        self::$jci_DbWorkFlowFactory = true;
        self::$instance = (new \org\allbinary\logic\control\workflow\DbWorkFlowFactory())->jinit_DbWorkFlowFactory_0();
    }

    public function initFields_DbWorkFlowFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_DbWorkFlowFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DbWorkFlowFactory();
        return $this;
    }
    public function getInstance_2(dynamic $abeClientInformation, dynamic $hashMap): dynamic {
        try {
            $className = $hashMap->get_1(\org\allbinary\business\DynamicObjectData::$NAME);
            $params = \JR::newArray(1, null);
            $classes = \JR::newArray(1, null);
            $classes->a[0] = \JR::getClass($hashMap);
            $params->a[0] = $hashMap;
            $anyType = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_4($abeClientInformation, $className, $classes, $params);
            return (new \org\allbinary\logic\control\workflow\WorkFlowWrapper())->jinit_WorkFlowWrapper_1($anyType);
        } catch (\Throwable $jxN69674) {
            $jcN69674 = \JR::caught($jxN69674);
            if (($jcN69674 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN69674;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getInstance(HashMap)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN69674 is \java\lang\Exception)) {
                $e = $jcN69674;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getInstance(HashMap)', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69674;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DbWorkFlowFactory(): void {
    \org\allbinary\logic\control\workflow\DbWorkFlowFactory::jclinit();
}

