// Generated Code Do Not Modify
namespace org\allbinary\logic\control\workflow;

class TagWorkFlowFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_TagWorkFlowFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TagWorkFlowFactory) {
            return;
        }
        self::$jci_TagWorkFlowFactory = true;
        self::$instance = (new \org\allbinary\logic\control\workflow\TagWorkFlowFactory())->jinit_TagWorkFlowFactory_0();
    }

    public function initFields_TagWorkFlowFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TagWorkFlowFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TagWorkFlowFactory();
        return $this;
    }
    public function getInstance_3(dynamic $abeClientInformation, dynamic $propertiesHashMap, dynamic $pageContext): dynamic {
        try {
            $workFlowClassName = $propertiesHashMap->get_1(\org\allbinary\business\DynamicObjectData::$NAME);
            $params = \JR::newArray(2, null);
            $classes = \JR::newArray(2, null);
            $classes->a[0] = \JR::getClass($propertiesHashMap);
            $classes->a[1] = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params->a[0] = $propertiesHashMap;
            $params->a[1] = $pageContext;
            return \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_4($abeClientInformation, $workFlowClassName, $classes, $params);
        } catch (\Throwable $jxN69679) {
            $jcN69679 = \JR::caught($jxN69679);
            if (($jcN69679 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN69679;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $workFlowClassName = $propertiesHashMap->get_1(\org\allbinary\business\DynamicObjectData::$NAME);
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Failed To Get Instance: ');
                $stringBuffer->append_1($workFlowClassName);
                $stringBuffer->append_1('->');
                $stringBuffer->append_1(\JR::getClass(self::$instance)->getName_0());
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($stringBuffer->toString_0(), $this, $commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else if (($jcN69679 is \java\lang\Exception)) {
                $e = $jcN69679;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $workFlowClassName = $propertiesHashMap->get_1(\org\allbinary\business\DynamicObjectData::$NAME);
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Failed To Get Instance: ');
                $stringBuffer->append_1($workFlowClassName);
                $stringBuffer->append_1('->');
                $stringBuffer->append_1(\JR::getClass(self::$instance)->getName_0());
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($stringBuffer->toString_0(), $this, $commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69679;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TagWorkFlowFactory(): void {
    \org\allbinary\logic\control\workflow\TagWorkFlowFactory::jclinit();
}

