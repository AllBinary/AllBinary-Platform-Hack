// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\configuration;

class InputAutomationModuleConfigurations extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $hashMap = null;
    public static bool $jci_InputAutomationModuleConfigurations = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationModuleConfigurations) {
            return;
        }
        self::$jci_InputAutomationModuleConfigurations = true;
    }

    public function initFields_InputAutomationModuleConfigurations(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_File(dynamic $abeClientInformation, dynamic $file): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModuleConfigurations();
        $this->setHashMap_1((new \java\util\HashMap())->jinit_HashMap_0());
        $bytes = \JR::newArray(100000, 0);
        $idFile = (new \java\io\FileInputStream())->jinit_FileInputStream_1($file);
        $length = $idFile->read_1($bytes);
        $data = \JR::newString($bytes);
        $endIndex = \JS::lastIndexOf_1($data, 62);
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1(\JS::substring_2($data, 0, \JR::i32($endIndex + 1)));
        $nodeList = $document->getElementsByTagName_1(\org\allbinary\input\automation\module\NewInputAutomationModulesData::$NAME);
        if (($nodeList->getLength_0() > 0)) {
            $nameNodeList = $document->getElementsByTagName_1(\org\allbinary\input\automation\module\InputAutomationModuleData::$NAME);
            $this->logUtil->putF_3(('Number Of Module(s) Specified: ' . \JR::str($nameNodeList->getLength_0())), $this, 'Contructor');
            $index = 0;
            for (; ($index < $nameNodeList->getLength_0()); $index = \JR::i32($index + 1)) {
                $node = $nameNodeList->item_1($index);
                $this->add_1((new \org\allbinary\input\automation\module\configuration\InputAutomationModuleConfiguration())->jinit_InputAutomationModuleConfiguration_2($abeClientInformation, $node));
            }
        }
        return $this;
    }
    public function jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_Document(dynamic $abeClientInformation, dynamic $document): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModuleConfigurations();
        $this->setHashMap_1((new \java\util\HashMap())->jinit_HashMap_0());
        $nameNodeList = $document->getElementsByTagName_1(\org\allbinary\input\automation\module\InputAutomationModuleData::$NAME);
        $this->logUtil->putF_3(('Number Of Module(s) Specified: ' . \JR::str($nameNodeList->getLength_0())), $this, 'Contructor');
        $index = 0;
        for (; ($index < $nameNodeList->getLength_0()); $index = \JR::i32($index + 1)) {
            $node = $nameNodeList->item_1($index);
            $this->add_1((new \org\allbinary\input\automation\module\configuration\InputAutomationModuleConfiguration())->jinit_InputAutomationModuleConfiguration_2($abeClientInformation, $node));
        }
        return $this;
    }
    public function jinit_InputAutomationModuleConfigurations_1(dynamic $inputAutomationModuleConfigurationList): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModuleConfigurations();
        $this->setHashMap_1((new \java\util\HashMap())->jinit_HashMap_0());
        $size = $inputAutomationModuleConfigurationList->size_0();
        $inputAutomationModuleConfiguration = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $inputAutomationModuleConfiguration = $inputAutomationModuleConfigurationList->get_1($index);
            $this->add_1($inputAutomationModuleConfiguration);
        }
        return $this;
    }
    public function jinit_InputAutomationModuleConfigurations_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModuleConfigurations();
        $this->setHashMap_1((new \java\util\HashMap())->jinit_HashMap_0());
        return $this;
    }
    public function add_1(dynamic $inputAutomationModuleConfiguration): void {
        $this->getHashMap_0()->put_2($inputAutomationModuleConfiguration->getClassName_0(), $inputAutomationModuleConfiguration);
    }
    public function remove_1(dynamic $inputAutomationModuleConfiguration): void {
        $this->getHashMap_0()->remove_1($inputAutomationModuleConfiguration->getClassName_0());
    }
    public function getHashMap_0(): dynamic {
        return $this->hashMap;
    }
    public function setHashMap_1(dynamic $hashMap): void {
        $this->hashMap = $hashMap;
    }
    public function jinit_InputAutomationModuleConfigurations_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isA($a2, 'File') || $a2 === null)) {
            return $this->jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_File($a1, $a2);
        }
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isA($a2, 'Document') || $a2 === null)) {
            return $this->jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_Document($a1, $a2);
        }
        return $this->jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_File($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationModuleConfigurations(): void {
    \org\allbinary\input\automation\module\configuration\InputAutomationModuleConfigurations::jclinit();
}

