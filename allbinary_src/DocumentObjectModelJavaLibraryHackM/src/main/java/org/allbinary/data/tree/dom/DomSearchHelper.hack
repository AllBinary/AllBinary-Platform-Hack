// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class DomSearchHelper extends \java\lang\Object_ {
    public static bool $jci_DomSearchHelper = false;

    public static function jclinit(): void {
        if (self::$jci_DomSearchHelper) {
            return;
        }
        self::$jci_DomSearchHelper = true;
    }

    public function initFields_DomSearchHelper(): this {
        return $this;
    }
    public function jinit_DomSearchHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DomSearchHelper();
        return $this;
    }
    public static function getNodeNoThrow_2(dynamic $nodeName, dynamic $nodeList): dynamic {
        $numberOfNodes = $nodeList->getLength_0();
        $index = 0;
        for (; ($index < $numberOfNodes); $index = \JR::i32($index + 1)) {
            $node = $nodeList->item_1($index);
            if ((\JV::compareTo_1($node->getNodeName_0(), $nodeName) == 0)) {
                return $node;
            }
        }
        return null;
    }
    public static function getNode_2(dynamic $nodeName, dynamic $nodeList): dynamic {
        $node = \org\allbinary\data\tree\dom\DomSearchHelper::getNodeNoThrow_2($nodeName, $nodeList);
        if (($node !== null)) {
            return $node;
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((\JR::s($nodeName) . ' Node Not Found in search')));
        }
    }
    public static function getChildNodeList_2(dynamic $nodeName, dynamic $nodeList): dynamic {
        $node = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($nodeName, $nodeList);
        return $node->getChildNodes_0();
    }
    public static function getAllNodes_2(dynamic $nodeName, dynamic $nodeList): dynamic {
        $vector = \org\allbinary\data\tree\dom\DomSearchHelper::getAllNodesNoThrow_2($nodeName, $nodeList);
        if (($vector === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((\JR::s($nodeName) . ' Node Not Found in search')));
        } else {
            return $vector;
        }
    }
    public static function getAllNodesNoThrow_2(dynamic $nodeName, dynamic $nodeList): dynamic {
        $nodeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $numberOfNodes = $nodeList->getLength_0();
        $index = 0;
        for (; ($index < $numberOfNodes); $index = \JR::i32($index + 1)) {
            $node = $nodeList->item_1($index);
            if ((\JV::compareTo_1($node->getNodeName_0(), $nodeName) == 0)) {
                $nodeVector->add_1($node);
            }
        }
        return $nodeVector;
    }
}

<<__DynamicallyCallable>>
function jclinit_DomSearchHelper(): void {
    \org\allbinary\data\tree\dom\DomSearchHelper::jclinit();
}

