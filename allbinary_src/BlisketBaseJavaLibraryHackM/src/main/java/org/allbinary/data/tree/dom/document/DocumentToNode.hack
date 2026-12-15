// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom\document;

class DocumentToNode extends \java\lang\Object_ {
    public static bool $jci_DocumentToNode = false;
    public static dynamic $XMLROOT = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>";
    public static dynamic $XMLROOTSTART = '<?xml';
    public static dynamic $XMLROOTEND = '?>';
    public static dynamic $XMLJSPROOTSTART = '<jsp:root';
    public static dynamic $XMLEND = '>';
    public static dynamic $XMLJSPROOTENDSTART = '</jsp:root';

    public static function jclinit(): void {
        if (self::$jci_DocumentToNode) {
            return;
        }
        self::$jci_DocumentToNode = true;
    }

    public function initFields_DocumentToNode(): this {
        return $this;
    }
    public function jinit_DocumentToNode_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DocumentToNode();
        return $this;
    }
    public static function convertDocumentToNodeString_1(dynamic $documentString): dynamic {
        $documentString = \org\allbinary\data\tree\dom\document\DocumentToNode::remove_3($documentString, self::$XMLJSPROOTSTART, self::$XMLEND);
        $documentString = \org\allbinary\data\tree\dom\document\DocumentToNode::remove_3($documentString, self::$XMLJSPROOTENDSTART, self::$XMLEND);
        $replaceXmlRoot = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2(self::$XMLROOT, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        return $replaceXmlRoot->all_1($documentString);
    }
    public static function removeXmlDefinitionFromDocumentString_1(dynamic $documentString): dynamic {
        return \org\allbinary\data\tree\dom\document\DocumentToNode::remove_3($documentString, self::$XMLROOTSTART, self::$XMLROOTEND);
    }
    public static function remove_3(dynamic $documentString, dynamic $start, dynamic $end): dynamic {
        $startIndex = 0;
        while (((((int)\JR::setL(inout $startIndex, (int)(\JS::indexOf_1($documentString, $start))))) != -1)) {
            if (($startIndex >= 0)) {
                $endIndex = \JS::indexOf_2($documentString, $end, $startIndex);
                if (($endIndex >= 0)) {
                    $startString = \JS::substring_2($documentString, 0, $startIndex);
                    $resultString = \JS::substring_1($documentString, \JR::i32($endIndex + 1));
                    return (\JR::s($startString) . \JR::s($resultString));
                }
            }
        }
        return $documentString;
    }
}

<<__DynamicallyCallable>>
function jclinit_DocumentToNode(): void {
    \org\allbinary\data\tree\dom\document\DocumentToNode::jclinit();
}

