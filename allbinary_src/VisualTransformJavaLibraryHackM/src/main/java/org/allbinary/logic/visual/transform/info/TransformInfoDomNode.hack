// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoDomNode extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $transformInfoInterface = null;
    public dynamic $mappedName = null;
    public static bool $jci_TransformInfoDomNode = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoDomNode) {
            return;
        }
        self::$jci_TransformInfoDomNode = true;
    }

    public function initFields_TransformInfoDomNode(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformInfoDomNode_1_Node(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoDomNode();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('Constructing TransformInfo From TransformInfoDomNode: ' . \JR::str($node->getNodeName_0())), $this, 'TransformInfoDomNode(Node node)');
        }
        $transformInfoData = \org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0();
        $attributes = $node->getAttributes_0();
        $attrNode = $attributes->getNamedItem_1($transformInfoData->NAME);
        $name = $attrNode->getValue_0();
        $nodeList = $node->getChildNodes_0();
        if (($nodeList->getLength_0() > 1)) {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Constructing Complete TransformInfo Node For: ');
                $stringBuffer->append_1($name);
                $stringBuffer->append_1(' with ');
                $stringBuffer->appendint_1(\JR::d2i($nodeList->getLength_0()));
                $stringBuffer->append_1(' children');
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'TransformInfoObjectConfigComponent(Node node)');
            }
            $objectFileNameNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($transformInfoData->OBJECTFILENAME, $nodeList);
            $objectFileName = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($objectFileNameNode);
            $objectConfigFileNameNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($transformInfoData->OBJECTCONFIGFILENAME, $nodeList);
            $objectConfigFileName = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($objectConfigFileNameNode);
            $templateFileNameNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($transformInfoData->TEMPLATEFILENAME, $nodeList);
            $templateFileName = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($templateFileNameNode);
            $dataFileNameNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($transformInfoData->DATAFILENAME, $nodeList);
            $dataFileName = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($dataFileNameNode);
            $this->transformInfoInterface = (new \org\allbinary\logic\visual\transform\info\TransformInfo())->jinit_TransformInfo_5($name, $objectFileName, $objectConfigFileName, $templateFileName, $dataFileName);
        } else {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Constructing Partial TransformInfo Node For: ');
                $stringBuffer->append_1($name);
                $stringBuffer->append_1(' with ');
                $stringBuffer->appendint_1(\JR::d2i($nodeList->getLength_0()));
                $stringBuffer->append_1(' children');
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'TransformInfoObjectConfigComponent(Node node)');
            }
            $this->transformInfoInterface = (new \org\allbinary\logic\visual\transform\info\TransformInfo())->jinit_TransformInfo_1($name);
        }
        $templateAttrNode = $attributes->getNamedItem_1($transformInfoData->MAPPED);
        if (($templateAttrNode !== null)) {
            $this->mappedName = $templateAttrNode->getValue_0();
        } else {
            $this->mappedName = $this->getTransformInfoInterface_0()->getName_0();
        }
        return $this;
    }
    public function jinit_TransformInfoDomNode_1_TransformInfoInterface(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoDomNode();
        $this->transformInfoInterface = $transformInfoInterface;
        $this->mappedName = $transformInfoInterface->getName_0();
        return $this;
    }
    public function jinit_TransformInfoDomNode_2_TransformInfoInterface_String(dynamic $transformInfoInterface, dynamic $mappedName): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoDomNode();
        $this->transformInfoInterface = $transformInfoInterface;
        $this->mappedName = $mappedName;
        return $this;
    }
    public function jinit_TransformInfoDomNode_2_String_String(dynamic $name, dynamic $mappedName): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoDomNode();
        $this->transformInfoInterface = (new \org\allbinary\logic\visual\transform\info\TransformInfo())->jinit_TransformInfo_1($name);
        $this->mappedName = $mappedName;
        return $this;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return $this->transformInfoInterface;
    }
    public function getMappedName_0(): dynamic {
        return $this->mappedName;
    }
    public function getReplaceKey_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("<transform:component name=\"");
        $stringBuffer->append_1('body');
        $stringBuffer->append_1("\"/>");
        $key = $stringBuffer->toString_0();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('Component Key: ' . \JR::s($key)), $this, 'getReplaceKey()');
        }
        return $key;
    }
    public function jinit_TransformInfoDomNode_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->jinit_TransformInfoDomNode_1_Node($a1);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null)) {
            return $this->jinit_TransformInfoDomNode_1_TransformInfoInterface($a1);
        }
        return $this->jinit_TransformInfoDomNode_1_Node($a1);
    }
    public function jinit_TransformInfoDomNode_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return $this->jinit_TransformInfoDomNode_2_String_String($a1, $a2);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return $this->jinit_TransformInfoDomNode_2_TransformInfoInterface_String($a1, $a2);
        }
        return $this->jinit_TransformInfoDomNode_2_String_String($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoDomNode(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoDomNode::jclinit();
}

