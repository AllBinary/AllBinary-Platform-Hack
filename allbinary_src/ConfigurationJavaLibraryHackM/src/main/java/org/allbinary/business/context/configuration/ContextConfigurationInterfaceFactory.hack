// Generated Code Do Not Modify
namespace org\allbinary\business\context\configuration;

class ContextConfigurationInterfaceFactory extends \java\lang\Object_ {
    public static bool $jci_ContextConfigurationInterfaceFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ContextConfigurationInterfaceFactory) {
            return;
        }
        self::$jci_ContextConfigurationInterfaceFactory = true;
        self::$instance = (new \org\allbinary\business\context\configuration\ContextConfigurationInterfaceFactory())->jinit_ContextConfigurationInterfaceFactory_0();
    }

    public function initFields_ContextConfigurationInterfaceFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ContextConfigurationInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ContextConfigurationInterfaceFactory();
        return $this;
    }
    public function getInstance_1_Document(dynamic $document): dynamic {
        $contextConfigurationData = \org\allbinary\business\context\configuration\ContextConfigurationData::getInstance_0();
        $contextConfigurationNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($contextConfigurationData->NAME, $document->getChildNodes_0());
        return (new \org\allbinary\business\context\configuration\ContextConfigurationView())->jinit_ContextConfigurationView_1($contextConfigurationNode)->getContextConfigurationInterface_0();
    }
    public function getInstance_1_String(dynamic $contextName): dynamic {
        $abPath = \org\allbinary\business\context\configuration\ContextConfigurationPathUtil::getAbPath_1($contextName);
        $contextConfigurationData = \org\allbinary\business\context\configuration\ContextConfigurationData::getInstance_0();
        $documentString = (new \org\allbinary\logic\control\crypt\file\CryptFileReader())->jinit_CryptFileReader_2($contextConfigurationData->UNCRYPTED_EXTENSION, $contextConfigurationData->ENCRYPTED_EXTENSION)->get_1($abPath);
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($documentString);
        return $this->getInstance_1($document);
    }
    public function getInstance_1(dynamic $a1): dynamic {
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->getInstance_1_String($a1);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->getInstance_1_Document($a1);
        }
        return $this->getInstance_1_String($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_ContextConfigurationInterfaceFactory(): void {
    \org\allbinary\business\context\configuration\ContextConfigurationInterfaceFactory::jclinit();
}

