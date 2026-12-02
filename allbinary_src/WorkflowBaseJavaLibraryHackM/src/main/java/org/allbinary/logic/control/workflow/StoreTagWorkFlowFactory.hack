// Generated Code Do Not Modify
namespace org\allbinary\logic\control\workflow;

class StoreTagWorkFlowFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_StoreTagWorkFlowFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreTagWorkFlowFactory) {
            return;
        }
        self::$jci_StoreTagWorkFlowFactory = true;
        self::$instance = (new \org\allbinary\logic\control\workflow\StoreTagWorkFlowFactory())->jinit_StoreTagWorkFlowFactory_0();
    }

    public function initFields_StoreTagWorkFlowFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StoreTagWorkFlowFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreTagWorkFlowFactory();
        return $this;
    }
    public function getInstance_3(dynamic $abeClientInformation, dynamic $propertiesHashMap, dynamic $pageContext): dynamic {
        try {
            $workFlowClassName = $propertiesHashMap->get_1(\org\allbinary\business\DynamicObjectData::$NAME);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORY)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Creating WorkFlow: ');
                $stringBuffer->append_1($workFlowClassName);
                $stringBuffer->append_1('->');
                $stringBuffer->append_1(\JR::getClass(self::$instance)->getName_0());
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $commonStrings->GET_INSTANCE);
            }
            $params = \JR::newArray(2, null);
            $classes = \JR::newArray(2, null);
            $classes->a[0] = \JR::getClass($propertiesHashMap);
            $classes->a[1] = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params->a[0] = $propertiesHashMap;
            $params->a[1] = $pageContext;
            return \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_4($abeClientInformation, $workFlowClassName, $classes, $params);
        } catch (\Throwable $jxN69693) {
            $jcN69693 = \JR::caught($jxN69693);
            if (($jcN69693 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN69693;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $workFlowClassName = $propertiesHashMap->get_1(\org\allbinary\business\DynamicObjectData::$NAME);
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Error Creating WorkFlow: ');
                $stringBuffer->append_1($workFlowClassName);
                $stringBuffer->append_1('->');
                $stringBuffer->append_1(\JR::getClass(self::$instance)->getName_0());
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($stringBuffer->toString_0(), $this, $commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else if (($jcN69693 is \java\lang\Exception)) {
                $e = $jcN69693;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $workFlowClassName = $propertiesHashMap->get_1(\org\allbinary\business\DynamicObjectData::$NAME);
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Error Creating WorkFlow: ');
                $stringBuffer->append_1($workFlowClassName);
                $stringBuffer->append_1('->');
                $stringBuffer->append_1(\JR::getClass(self::$instance)->getName_0());
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($stringBuffer->toString_0(), $this, $commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69693;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreTagWorkFlowFactory(): void {
    \org\allbinary\logic\control\workflow\StoreTagWorkFlowFactory::jclinit();
}

