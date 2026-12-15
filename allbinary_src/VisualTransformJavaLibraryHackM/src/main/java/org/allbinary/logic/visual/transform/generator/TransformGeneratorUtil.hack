// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\generator;

class TransformGeneratorUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_TransformGeneratorUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TransformGeneratorUtil) {
            return;
        }
        self::$jci_TransformGeneratorUtil = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\generator\TransformGeneratorUtil())->jinit_TransformGeneratorUtil_0();
    }

    public function initFields_TransformGeneratorUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TransformGeneratorUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformGeneratorUtil();
        return $this;
    }
    public function generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(dynamic $abeClientInformation, dynamic $transformInfoInterface, dynamic $ownerTransformInfoInterface): void {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('Generating View: ' . \JR::s($transformInfoInterface->getName_0())), $this, 'generate()');
            }
            $componentInterface = \org\allbinary\logic\visual\transform\TransformFactory::getInstance_0()->getInstance_3($abeClientInformation, $transformInfoInterface->getName_0(), $ownerTransformInfoInterface);
            $result = $componentInterface->view_0();
            $httpTransformInfoInterface = $componentInterface->getTransformInfoInterface_0();
            $inputOutputTypeData = \org\allbinary\logic\io\InputOutputTypeData::getInstance_0();
            if ((\JS::indexOf_1($result, '<HTML>') >= 0)) {
                $httpTransformInfoInterface->getPropertiesHashMap_0()->put_2($inputOutputTypeData->NAME, $inputOutputTypeData->DEFAULT);
            } else {
                $httpTransformInfoInterface->getPropertiesHashMap_0()->put_2($inputOutputTypeData->NAME, $inputOutputTypeData->DEFAULT_FRAGMENT);
            }
            (new \org\allbinary\logic\visual\transform\info\objectConfig\generator\StoreFileGenerator())->jinit_StoreFileGenerator_1($componentInterface->getTransformInfoInterface_0())->process_1($result);
        } catch (\Throwable $jxN71021) {
            $jcN71021 = \JR::caught($jxN71021);
            if (($jcN71021 is \java\lang\Exception)) {
                $e = $jcN71021;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to generate a view', $this, 'generate()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71021;
            }
        }
    }
    public function generate_3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface(dynamic $abeClientInformation, dynamic $transformInfoDomNode, dynamic $ownerTransformInfoInterface): void {
        $this->generate_3($abeClientInformation, $transformInfoDomNode->getTransformInfoInterface_0(), $ownerTransformInfoInterface);
    }
    public function generate_3(dynamic $a1, dynamic $a2, dynamic $a3): void {
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isA($a2, 'TransformInfoInterface') || $a2 === null) && (\JR::isA($a3, 'TransformInfoInterface') || $a3 === null)) {
            $this->generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface($a1, $a2, $a3); return;
        }
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isA($a2, 'TransformInfoDomNode') || $a2 === null) && (\JR::isA($a3, 'TransformInfoInterface') || $a3 === null)) {
            $this->generate_3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface($a1, $a2, $a3); return;
        }
        $this->generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface($a1, $a2, $a3); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformGeneratorUtil(): void {
    \org\allbinary\logic\visual\transform\generator\TransformGeneratorUtil::jclinit();
}

