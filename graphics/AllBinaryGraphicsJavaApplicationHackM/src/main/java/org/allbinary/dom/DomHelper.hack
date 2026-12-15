// Generated Code Do Not Modify
namespace org\allbinary\dom;

class DomHelper extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_DomHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DomHelper) {
            return;
        }
        self::$jci_DomHelper = true;
        self::$instance = (new \org\allbinary\dom\DomHelper())->jinit_DomHelper_0();
    }

    public function initFields_DomHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_DomHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DomHelper();
        return $this;
    }
    public function createDocument_0(): dynamic {
        try {
            $factory = \javax\xml\parsers\DocumentBuilderFactory::newInstance_0();
            $builder = $factory->newDocumentBuilder_0();
            $document = $builder->newDocument_0();
            return $document;
        } catch (\Throwable $jxN70254) {
            $jcN70254 = \JR::caught($jxN70254);
            if (($jcN70254 is \java\lang\Exception)) {
                $e = $jcN70254;
            return null;
            } else {
                throw $jxN70254;
            }
        }
    }
    public function createDocument_1(dynamic $xmlFile): dynamic {
        try {
            $factory = \javax\xml\parsers\DocumentBuilderFactory::newInstance_0();
            $builder = $factory->newDocumentBuilder_0();
            $document = $builder->parse_1($xmlFile);
            return $document;
        } catch (\Throwable $jxN70475) {
            $jcN70475 = \JR::caught($jxN70475);
            if (($jcN70475 is \java\lang\Exception)) {
                $e = $jcN70475;
            throw \JR::t($e);
            } else {
                throw $jxN70475;
            }
        }
    }
    public function toString_1(dynamic $document): dynamic {
        try {
            $domSource = (new \javax\xml\transform\dom\DOMSource())->jinit_DOMSource_1($document);
            $byteArrayOutputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            $streamResult = (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($byteArrayOutputStream);
            $copyTransformerFactory = \javax\xml\transform\TransformerFactory::newInstance_0();
            $copyTransformer = $copyTransformerFactory->newTransformer_0();
            $copyTransformer->transform_2($domSource, $streamResult);
            return $byteArrayOutputStream->toString_0();
        } catch (\Throwable $jxN70743) {
            $jcN70743 = \JR::caught($jxN70743);
            if (($jcN70743 is \java\lang\Exception)) {
                $e = $jcN70743;
            throw \JR::t($e);
            } else {
                throw $jxN70743;
            }
        }
    }
    public function save_2(dynamic $file, dynamic $document): void {
        try {
            $copyTransformerFactory = \javax\xml\transform\TransformerFactory::newInstance_0();
            $copyTransformer = $copyTransformerFactory->newTransformer_0();
            $domSource = (new \javax\xml\transform\dom\DOMSource())->jinit_DOMSource_1($document);
            $file->createNewFile_0();
            $streamResult = (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($file);
            $copyTransformer->transform_2($domSource, $streamResult);
        } catch (\Throwable $jxN71143) {
            $jcN71143 = \JR::caught($jxN71143);
            if (($jcN71143 is \java\lang\Exception)) {
                $e = $jcN71143;
            throw \JR::t($e);
            } else {
                throw $jxN71143;
            }
        }
    }
    public function getChildNodeList_2(dynamic $nodeName, dynamic $nodeList): dynamic {
        $numberOfNodes = $nodeList->getLength_0();
        $index = 0;
        for (; ($index < $numberOfNodes); $index = \JR::i32($index + 1)) {
            $node = $nodeList->item_1($index);
            if ((\JV::compareTo_1($node->getNodeName_0(), $nodeName) == 0)) {
                return $node->getChildNodes_0();
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((\JR::s($nodeName) . ' Node Not Found')));
    }
    public function getChildrenWithoutTextNodes_2(dynamic $nodeName, dynamic $nodeList): dynamic {
        $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $childNodeList = $this->getChildNodeList_2($nodeName, $nodeList);
        $numberOfChildren = $childNodeList->getLength_0();
        $index = 0;
        for (; ($index < $numberOfChildren); $index = \JR::i32($index + 1)) {
            $node = $childNodeList->item_1($index);
            if ((!\JR::same($node->getNodeType_0(), \org\w3c\dom\Node::$TEXT_NODE))) {
                $list->add_1($node);
            }
        }
        return $list;
    }
    public function getWithoutTextNodes_1(dynamic $nodeList): dynamic {
        $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $numberOfChildren = $nodeList->getLength_0();
        $index = 0;
        for (; ($index < $numberOfChildren); $index = \JR::i32($index + 1)) {
            $node = $nodeList->item_1($index);
            if ((!\JR::same($node->getNodeType_0(), \org\w3c\dom\Node::$TEXT_NODE))) {
                $list->add_1($node);
            }
        }
        return $list;
    }
    public function searchNodeList_2_String_NodeList(dynamic $nodeName, dynamic $nodeList): dynamic {
        $numberOfNodes = $nodeList->getLength_0();
        $index = 0;
        for (; ($index < $numberOfNodes); $index = \JR::i32($index + 1)) {
            $node = $nodeList->item_1($index);
            $this->logUtil->putF_3(('NodeName: ' . \JR::str($node->getNodeName_0())), $this, 'searchNodeList');
            if ((\JV::compareTo_1($node->getNodeName_0(), $nodeName) == 0)) {
                return $node;
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((\JR::s($nodeName) . ' Node Not Found in search')));
    }
    public function searchNodeList_2_String_BasicArrayList(dynamic $nodeName, dynamic $nodeList): dynamic {
        $numberOfNodes = $nodeList->size_0();
        $index = 0;
        for (; ($index < $numberOfNodes); $index = \JR::i32($index + 1)) {
            $node = $nodeList->get_1($index);
            $this->logUtil->putF_3(('NodeName: ' . \JR::str($node->getNodeName_0())), $this, 'searchNodeList');
            if ((\JV::compareTo_1($node->getNodeName_0(), $nodeName) == 0)) {
                return $node;
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((\JR::s($nodeName) . ' Node Not Found in search')));
    }
    public function searchNodeList_2(dynamic $a1, dynamic $a2): dynamic {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isA($a2, 'NodeList') || $a2 === null)) {
            return $this->searchNodeList_2_String_NodeList($a1, $a2);
        }
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isA($a2, 'BasicArrayList') || $a2 === null)) {
            return $this->searchNodeList_2_String_BasicArrayList($a1, $a2);
        }
        return $this->searchNodeList_2_String_NodeList($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_DomHelper(): void {
    \org\allbinary\dom\DomHelper::jclinit();
}

