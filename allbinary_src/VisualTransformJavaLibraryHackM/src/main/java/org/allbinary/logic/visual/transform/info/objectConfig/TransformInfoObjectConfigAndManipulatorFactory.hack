// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info\objectConfig;

class TransformInfoObjectConfigAndManipulatorFactory extends \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigAndManipulatorFactoryBase {
    public dynamic $logUtil = null;
    public static bool $jci_TransformInfoObjectConfigAndManipulatorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoObjectConfigAndManipulatorFactory) {
            return;
        }
        self::$jci_TransformInfoObjectConfigAndManipulatorFactory = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigAndManipulatorFactory())->jinit_TransformInfoObjectConfigAndManipulatorFactory_0();
    }

    public function initFields_TransformInfoObjectConfigAndManipulatorFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TransformInfoObjectConfigAndManipulatorFactory_0(): this {
        $this->jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0();
        $this->initFields_TransformInfoObjectConfigAndManipulatorFactory();
        return $this;
    }
    public function getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(dynamic $abeClientInformation, dynamic $transformInfoInterface, dynamic $objectConfigFileAbPath): dynamic {
        try {
            $data = (new \org\allbinary\logic\control\crypt\file\CryptFileReader())->jinit_CryptFileReader_2(\org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigData::getInstance_0()->UNCRYPTED_EXTENSION, \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigData::getInstance_0()->ENCRYPTED_EXTENSION)->get_1($objectConfigFileAbPath);
            return $this->getInstance_3($abeClientInformation, $transformInfoInterface, \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($data));
        } catch (\Throwable $jxN72514) {
            $jcN72514 = \JR::caught($jxN72514);
            if (($jcN72514 is \java\lang\Exception)) {
                $e = $jcN72514;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Could Not Load Object Config', self::getInstance_0(), $this->commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72514;
            }
        }
    }
    public function getInstance_2(dynamic $abeClientInformation, dynamic $transformInfoInterface): dynamic {
        try {
            $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
            if ((($transformInfoInterface !== null) && (!$stringValidationUtil->isEmpty_1($transformInfoInterface->getStoreName_0())))) {
                return (new \org\allbinary\logic\visual\transform\info\objectConfig\GenericStoreTransformInfoObjectConfig())->jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation, $transformInfoInterface);
            } else {
                return (new \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfig())->jinit_TransformInfoObjectConfig_1($transformInfoInterface);
            }
        } catch (\Throwable $jxN72982) {
            $jcN72982 = \JR::caught($jxN72982);
            if (($jcN72982 is \java\lang\Exception)) {
                $e = $jcN72982;
            $error = 'Failed To Get Instance: ';
            if (($transformInfoInterface !== null)) {
                $error = (\JR::s($error) . \JR::s($transformInfoInterface->getName_0()));
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, self::getInstance_0(), $this->commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72982;
            }
        }
    }
    public function getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(dynamic $abeClientInformation, dynamic $transformInfoInterface, dynamic $document): dynamic {
        try {
            $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
            if ((($transformInfoInterface !== null) && (!$stringValidationUtil->isEmpty_1($transformInfoInterface->getStoreName_0())))) {
                return (new \org\allbinary\logic\visual\transform\info\objectConfig\GenericStoreTransformInfoObjectConfig())->jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation, $transformInfoInterface, $document);
            } else {
                return (new \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfig())->jinit_TransformInfoObjectConfig_2($transformInfoInterface, $document);
            }
        } catch (\Throwable $jxN73578) {
            $jcN73578 = \JR::caught($jxN73578);
            if (($jcN73578 is \java\lang\Exception)) {
                $e = $jcN73578;
            $error = 'Failed To Get Instance: ';
            if (($transformInfoInterface !== null)) {
                $error = (\JR::s($error) . \JR::s($transformInfoInterface->getName_0()));
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, self::getInstance_0(), 'getInstance(document)', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN73578;
            }
        }
    }
    public function getInstance_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isA($a2, 'TransformInfoInterface') || $a2 === null) && (\JR::isA($a3, 'AbPath') || $a3 === null)) {
            return $this->getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isA($a2, 'TransformInfoInterface') || $a2 === null) && (\JR::isA($a3, 'Document') || $a3 === null)) {
            return $this->getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document($a1, $a2, $a3);
        }
        return $this->getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoObjectConfigAndManipulatorFactory(): void {
    \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigAndManipulatorFactory::jclinit();
}

