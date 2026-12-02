// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform;

class TransformFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_TransformFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TransformFactory) {
            return;
        }
        self::$jci_TransformFactory = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\TransformFactory())->jinit_TransformFactory_0();
    }

    public function initFields_TransformFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TransformFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformFactory();
        return $this;
    }
    public function getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface(dynamic $abeClientInformation, dynamic $viewName, dynamic $ownerTransformInfoInterface): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORY)) {
                $this->logUtil->putF_3(('Creating Transform: ' . \JR::s($viewName)), $this, $this->commonStrings->GET_INSTANCE);
            }
            $ownerTransformInfoHttpInterface = $ownerTransformInfoInterface;
            $transformInfoEntity = \org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0();
            $transformInfoInterface = $transformInfoEntity->get_3($viewName, $ownerTransformInfoHttpInterface->getPropertiesHashMap_0(), $ownerTransformInfoHttpInterface->getPageContext_0());
            if (($transformInfoInterface === null)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View In DB: ' . \JR::s($viewName))));
            }
            $transformInfoInterface->setChild_0();
            $anyType = \org\allbinary\logic\visual\transform\info\TransformInfoObjectFactory::getInstance_0()->getInstance_2($abeClientInformation, $transformInfoInterface);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORY)) {
                $this->logUtil->putF_3(('Created Transform: ' . \JR::s($viewName)), $this, $this->commonStrings->GET_INSTANCE);
            }
            return $anyType;
        } catch (\Throwable $jxN73368) {
            $jcN73368 = \JR::caught($jxN73368);
            if (($jcN73368 is \java\lang\Exception)) {
                $e = $jcN73368;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN73368;
            }
        }
    }
    public function getInstance_3_AbeClientInformationInterface_HashMap_PageContext(dynamic $abeClientInformation, dynamic $propertiesHashMap, dynamic $pageContext): dynamic {
        try {
            $transformInfoData = \org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORY)) {
                $this->logUtil->putF_3(('Creating Transform: ' . \JR::str($propertiesHashMap->get_1($transformInfoData->NAME))), $this, $this->commonStrings->GET_INSTANCE);
            }
            $transformInfoEntity = \org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0();
            $transformInfoInterface = $transformInfoEntity->get_3($propertiesHashMap->get_1($transformInfoData->NAME), $propertiesHashMap, $pageContext);
            if (($transformInfoInterface !== null)) {
                $transformInfoInterface->override_1($propertiesHashMap);
            } else {
                $transformInfoInterface = \org\allbinary\logic\visual\transform\info\TransformInfoHttpFactory::getInstance_2($propertiesHashMap, $pageContext);
            }
            $anyType = \org\allbinary\logic\visual\transform\info\TransformInfoObjectFactory::getInstance_0()->getInstance_2($abeClientInformation, $transformInfoInterface);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORY)) {
                $this->logUtil->putF_3(('Created Transform: ' . \JR::str($propertiesHashMap->get_1($transformInfoData->NAME))), $this, $this->commonStrings->GET_INSTANCE);
            }
            return $anyType;
        } catch (\Throwable $jxN74299) {
            $jcN74299 = \JR::caught($jxN74299);
            if (($jcN74299 is \java\lang\Exception)) {
                $e = $jcN74299;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Failed To Get Instance: ');
                $stringBuffer->append_1($propertiesHashMap->get_1(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->NAME));
                $stringBuffer->append_1('->TransformFactory');
                $this->logUtil->put_4($stringBuffer->toString_0(), $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN74299;
            }
        }
    }
    public function getInstance_2(dynamic $abeClientInformation, dynamic $transformInfoInterface): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORY)) {
                $this->logUtil->putF_3(('Creating Transform: ' . \JR::s($transformInfoInterface->getName_0())), $this, 'getInstance(TransformInfoInterface)');
            }
            $anyType = \org\allbinary\logic\visual\transform\info\TransformInfoObjectFactory::getInstance_0()->getInstance_2($abeClientInformation, $transformInfoInterface);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORY)) {
                $this->logUtil->putF_3(('Created Transform: ' . \JR::s($transformInfoInterface->getName_0())), $this, 'getInstance(TransformInfoInterface)');
            }
            return $anyType;
        } catch (\Throwable $jxN75530) {
            $jcN75530 = \JR::caught($jxN75530);
            if (($jcN75530 is \java\lang\Exception)) {
                $e = $jcN75530;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(TransformInfoInterface)', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN75530;
            }
        }
    }
    public function getInstance_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if (\JR::isA($a1, 'AbeClientInformationInterface') && \JR::isStr($a2) && \JR::isA($a3, 'TransformInfoInterface')) {
            return $this->getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface($a1, $a2, $a3);
        }
        if (\JR::isA($a1, 'AbeClientInformationInterface') && \JR::isA($a2, 'HashMap') && \JR::isA($a3, 'PageContext')) {
            return $this->getInstance_3_AbeClientInformationInterface_HashMap_PageContext($a1, $a2, $a3);
        }
        return $this->getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformFactory(): void {
    \org\allbinary\logic\visual\transform\TransformFactory::jclinit();
}

