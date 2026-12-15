// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration\profile\actions;

class GenericProfileActions extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface, \org\allbinary\data\tree\dom\document\mapping\DomDocumentMappingInterface {
    public dynamic $logUtil = null;
    public dynamic $commonFileStrings = null;
    public dynamic $name = null;
    public dynamic $genericProfileActionsJPanel = null;
    public dynamic $actionsDefaultListModelHelper = null;
    public dynamic $hashMap = null;
    public static bool $jci_GenericProfileActions = false;
    public static dynamic $DEFAULT_PROFILE_ACTIONS_PATH = null;

    public static function jclinit(): void {
        if (self::$jci_GenericProfileActions) {
            return;
        }
        self::$jci_GenericProfileActions = true;
        self::$DEFAULT_PROFILE_ACTIONS_PATH = (\JR::s(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfiles::$DEFAULT_PROFILES_PATH) . 'actions/');
    }

    public function initFields_GenericProfileActions(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonFileStrings = \org\allbinary\logic\io\file\CommonDataFileStrings::getInstance_0();
        return $this;
    }
    public function jinit_GenericProfileActions_2(dynamic $genericProfileActionsJPanel, dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActions();
        $this->setName_1($name);
        $this->init_1($genericProfileActionsJPanel);
        $this->load_0();
        return $this;
    }
    public function jinit_GenericProfileActions_3_GenericProfileActionsJPanel_AbPath_String(dynamic $genericProfileActionsJPanel, dynamic $abPath, dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActions();
        $this->setName_1($name);
        $this->init_1($genericProfileActionsJPanel);
        $this->load_0();
        return $this;
    }
    public function jinit_GenericProfileActions_3_GenericProfileActionsJPanel_FileInputStream_String(dynamic $genericProfileActionsJPanel, dynamic $fileInputStream, dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActions();
        $this->setName_1($name);
        $this->init_1($genericProfileActionsJPanel);
        $this->fileInit_1($fileInputStream);
        return $this;
    }
    public function init_1(dynamic $genericProfileActionsJPanel): void {
        $this->setGenericProfileActionsJPanel_1($genericProfileActionsJPanel);
        $this->actionsDefaultListModelHelper = (new \org\allbinary\input\automation\module\DefaultListModelHelper())->jinit_DefaultListModelHelper_0();
        $this->setHashMap_1((new \java\util\HashMap())->jinit_HashMap_0());
    }
    public function save_0(): void {
        $idFile = (new \java\io\FileOutputStream())->jinit_FileOutputStream_1(((\JR::s(self::$DEFAULT_PROFILE_ACTIONS_PATH) . \JR::s($this->getName_0())) . \JR::s($this->commonFileStrings->_XML)));
        $idOutData = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($idFile);
        $idOutData->writeBytes_1(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->toXmlDoc_0()));
    }
    public function getFile_1(dynamic $name): dynamic {
        $fileName = ((\JR::s(self::$DEFAULT_PROFILE_ACTIONS_PATH) . \JR::s($name)) . \JR::s($this->commonFileStrings->_XML));
        return (new \java\io\File())->jinit_File_1($fileName);
    }
    public function load_0(): void {
        $file = $this->getFile_1($this->getName_0());
        if ($file->isFile_0()) {
            $idFile = (new \java\io\FileInputStream())->jinit_FileInputStream_1($file);
            $this->fileInit_1($idFile);
        } else {
            $this->logUtil->putF_3(('No Profile: ' . \JR::str($file->getAbsolutePath_0())), $this, 'Contructor');
        }
    }
    public function fileInit_1(dynamic $fileInputStream): void {
        $bytes = \JR::newArray(100000, 0);
        $length = $fileInputStream->read_1($bytes);
        $data = \JR::newString($bytes);
        $endIndex = \JS::lastIndexOf_1($data, 62);
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1(\JS::substring_2($data, 0, \JR::i32($endIndex + 1)));
        $nameNodeList = $document->getElementsByTagName_1(\org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActionsData::$NAME);
        $this->logUtil->putF_3(('Number Of Profiles Specified: ' . \JR::str($nameNodeList->getLength_0())), $this, 'Contructor');
        $index = 0;
        for (; ($index < $nameNodeList->getLength_0()); $index = \JR::i32($index + 1)) {
            $node = $nameNodeList->item_1($index);
            $nodeList = $node->getChildNodes_0();
            if (($nodeList !== null)) {
                $this->initActions_1($nodeList);
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((\JR::s(\org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActionData::$NAME) . ' Name Node Node Children')));
            }
        }
        $this->logUtil->putF_3((('Loaded: ' . ($this->getHashMap_0()->size_0())) . ' Configuration Profile Action(s)'), $this, 'Contructor');
        $this->getDefaultListModelHelper_0()->initDefaultModelList_0();
    }
    public function initActions_1(dynamic $nodeList): void {
        $index = 0;
        for (; ($index < $nodeList->getLength_0()); $index = \JR::i32($index + 1)) {
            $actionNode = $nodeList->item_1($index);
            if (($actionNode !== null)) {
                $genericConfigurationProfileAction = (new \org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileAction())->jinit_GenericProfileAction_2($this->getGenericProfileActionsJPanel_0()->getGenericProfileActionJPanel_0(), $actionNode);
                $this->getHashMap_0()->put_2($genericConfigurationProfileAction->getName_0(), $genericConfigurationProfileAction);
                $this->getDefaultListModelHelper_0()->add_1($genericConfigurationProfileAction->getName_0());
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((\JR::s(\org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActionData::$NAME) . ' Node Null')));
            }
        }
    }
    public function getDefaultListModelHelper_0(): dynamic {
        return $this->actionsDefaultListModelHelper;
    }
    public function getAction_1(dynamic $string): dynamic {
        return $this->getHashMap_0()->get_1($string);
    }
    public function add_1(dynamic $name): void {
        $genericProfileAction = (new \org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileAction())->jinit_GenericProfileAction_1($name);
        $this->getHashMap_0()->put_2($genericProfileAction->getName_0(), $genericProfileAction);
        $this->getDefaultListModelHelper_0()->add_1($genericProfileAction->getName_0());
        $this->getDefaultListModelHelper_0()->initDefaultModelList_0();
        $this->save_0();
    }
    public function remove_1(dynamic $name): void {
        $this->getHashMap_0()->remove_1($name);
        $this->getDefaultListModelHelper_0()->remove_1($name);
        $this->getDefaultListModelHelper_0()->initDefaultModelList_0();
        $this->save_0();
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $this->logUtil->putF_3(('HashMap: ' . \JR::s($hashMap->toString_0())), $this, 'toHashMap()');
        return $hashMap;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = $document->createElement_1(\org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActionsData::$NAME);
        $set = $this->getHashMap_0()->keySet_0();
        $actionNameArray = $set->toArray_0();
        $size = \JR::alen($actionNameArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $nextActionName = $actionNameArray->a[$index];
            $nextGenericProfileAction = $this->getAction_1($nextActionName);
            $node->appendChild_1($nextGenericProfileAction->toXmlNode_1($document));
        }
        return $node;
    }
    public function toXmlDoc_0(): dynamic {
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
        $node = $this->toXmlNode_1($document);
        $document->appendChild_1($node);
        return $document;
    }
    public function getGenericProfileActionsJPanel_0(): dynamic {
        return $this->genericProfileActionsJPanel;
    }
    public function setGenericProfileActionsJPanel_1(dynamic $genericProfileActionsJPanel): void {
        $this->genericProfileActionsJPanel = $genericProfileActionsJPanel;
    }
    public function getHashMap_0(): dynamic {
        return $this->hashMap;
    }
    public function setHashMap_1(dynamic $hashMap): void {
        $this->hashMap = $hashMap;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function jinit_GenericProfileActions_3(dynamic $a1, dynamic $a2, dynamic $a3): this {
        if ((\JR::isA($a1, 'GenericProfileActionsJPanel') || $a1 === null) && (\JR::isA($a2, 'AbPath') || $a2 === null) && (\JR::isStr($a3) || $a3 === null)) {
            return $this->jinit_GenericProfileActions_3_GenericProfileActionsJPanel_AbPath_String($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'GenericProfileActionsJPanel') || $a1 === null) && (\JR::isA($a2, 'FileInputStream') || $a2 === null) && (\JR::isStr($a3) || $a3 === null)) {
            return $this->jinit_GenericProfileActions_3_GenericProfileActionsJPanel_FileInputStream_String($a1, $a2, $a3);
        }
        return $this->jinit_GenericProfileActions_3_GenericProfileActionsJPanel_AbPath_String($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileActions(): void {
    \org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActions::jclinit();
}

