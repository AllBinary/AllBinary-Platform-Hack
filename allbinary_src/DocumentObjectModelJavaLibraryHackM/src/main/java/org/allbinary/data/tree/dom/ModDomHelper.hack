// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class ModDomHelper extends \java\lang\Object_ {
    public static bool $jci_ModDomHelper = false;

    public static function jclinit(): void {
        if (self::$jci_ModDomHelper) {
            return;
        }
        self::$jci_ModDomHelper = true;
    }

    public function initFields_ModDomHelper(): this {
        return $this;
    }
    public function jinit_ModDomHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ModDomHelper();
        return $this;
    }
    public static function createTextNode_3(dynamic $document, dynamic $name, dynamic $text): dynamic {
        $newValueNode = $document->createElement_1($name);
        $newValueTextNode = $document->createTextNode_1($text);
        $newValueNode->appendChild_1($newValueTextNode);
        return $newValueNode;
    }
    public static function createValueNode_2(dynamic $document, dynamic $text): dynamic {
        return \org\allbinary\data\tree\dom\ModDomHelper::createTextNode_3($document, \org\allbinary\data\tree\dom\DomData::$VALUE, $text);
    }
    public static function createNameNode_2(dynamic $document, dynamic $text): dynamic {
        return \org\allbinary\data\tree\dom\ModDomHelper::createTextNode_3($document, \org\allbinary\data\tree\dom\DomData::$NAME, $text);
    }
    public static function createIndexNode_2(dynamic $document, int $index): dynamic {
        return \org\allbinary\data\tree\dom\ModDomHelper::createTextNode_3($document, \org\allbinary\data\tree\dom\DomData::$INDEX, \JN::toString_0(\JR::box('Integer', $index)));
    }
    public static function createNameValueNodes_4_Document_String_String_String(dynamic $document, dynamic $elementName, dynamic $nameText, dynamic $valueText): dynamic {
        $newNode = $document->createElement_1($elementName);
        $newNode->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameNode_2($document, $nameText));
        $newNode->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createValueNode_2($document, $valueText));
        return $newNode;
    }
    public static function createNameValueNodes_3_Document_String_String(dynamic $document, dynamic $elementNameAndNameText, dynamic $valueText): dynamic {
        $newNode = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_4($document, $elementNameAndNameText, $elementNameAndNameText, $valueText);
        return $newNode;
    }
    public static function createNameValueIndexNodes_4_Document_String_int_String(dynamic $document, dynamic $elementNameAndNameText, int $index, dynamic $valueText): dynamic {
        $newNode = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $elementNameAndNameText, $valueText);
        $newNode->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createIndexNode_2($document, $index));
        return $newNode;
    }
    public static function createNameValueNodes_3_Document_String_HashMap(dynamic $document, dynamic $rootNode, dynamic $hashMap): dynamic {
        $node = $document->createElement_1($rootNode);
        return \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $node, $hashMap);
    }
    public static function createNameValueNodes_3_Document_Node_HashMap(dynamic $document, dynamic $node, dynamic $hashMap): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $keySet = $hashMap->keySet_0();
        $keyArray = $keySet->toArray_0();
        $size = \JR::alen($keyArray);
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $objectKey = $keyArray->a[$i];
            $name = $objectKey;
            $anyType = $hashMap->get_1($objectKey);
            if (($anyType === null)) {
                $value = $stringUtil->EMPTY_STRING;
                $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $name, $value));
            } else if (\JR::instanceOf($anyType, 'String')) {
                $value = $stringUtil->getNonNull_1($anyType);
                $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $name, $value));
            } else if (($anyType is \java\util\HashMap)) {
                $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $name, $hashMap));
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('HashMap value is the wrong instance and is: ' . \JR::s(\org\allbinary\logic\java\anyType\clazz\ClassUtil::viewAll_2($anyType, \org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE)))));
            }
        }
        return $node;
    }
    public static function createNameValueNodes_4_Document_String_String_BasicArrayList(dynamic $document, dynamic $rootNodeName, dynamic $duplicateNodeName, dynamic $valueVector): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $node = $document->createElement_1($rootNodeName);
        $size = $valueVector->size_0();
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $value = $stringUtil->getNonNull_1($valueVector->get_1($i));
            $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $duplicateNodeName, $value));
        }
        return $node;
    }
    public static function createNameValueIndexNodes_4_Document_String_String_BasicArrayList(dynamic $document, dynamic $rootNodeName, dynamic $duplicateNodeName, dynamic $valueVector): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $node = $document->createElement_1($rootNodeName);
        $size = $valueVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $value = $stringUtil->getNonNull_1($valueVector->get_1($index));
            $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueIndexNodes_4($document, $duplicateNodeName, $index, $value));
        }
        return $node;
    }
    public static function createNodeWithValueNodes_3_Document_String_HashMap(dynamic $document, dynamic $rootNode, dynamic $hashMap): dynamic {
        $node = $document->createElement_1($rootNode);
        return \org\allbinary\data\tree\dom\ModDomHelper::createNodeWithValueNodes_3($document, $node, $hashMap);
    }
    public static function createNodeWithValueNodes_3_Document_Node_HashMap(dynamic $document, dynamic $node, dynamic $hashMap): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $keySet = $hashMap->keySet_0();
        $keyArray = $keySet->toArray_0();
        $size = \JR::alen($keyArray);
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $name = $keyArray->a[$i];
            $anyType = $hashMap->get_1($name);
            $value = $stringUtil->getNonNull_1($anyType);
            $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createTextNode_3($document, $name, $value));
        }
        return $node;
    }
    public static function createNameValueNodes_4(dynamic $a1, dynamic $a2, dynamic $a3, dynamic $a4): dynamic {
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null) && (\JR::isStr($a4) || $a4 === null)) {
            return self::createNameValueNodes_4_Document_String_String_String($a1, $a2, $a3, $a4);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null) && (\JR::isA($a4, 'BasicArrayList') || $a4 === null)) {
            return self::createNameValueNodes_4_Document_String_String_BasicArrayList($a1, $a2, $a3, $a4);
        }
        return self::createNameValueNodes_4_Document_String_String_String($a1, $a2, $a3, $a4);
    }
    public static function createNameValueNodes_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null)) {
            return self::createNameValueNodes_3_Document_String_String($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isA($a3, 'HashMap') || $a3 === null)) {
            return self::createNameValueNodes_3_Document_String_HashMap($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isA($a2, 'Node') || $a2 === null) && (\JR::isA($a3, 'HashMap') || $a3 === null)) {
            return self::createNameValueNodes_3_Document_Node_HashMap($a1, $a2, $a3);
        }
        return self::createNameValueNodes_3_Document_String_String($a1, $a2, $a3);
    }
    public static function createNameValueIndexNodes_4(dynamic $a1, dynamic $a2, mixed $a3, dynamic $a4): dynamic {
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && \JR::isInt($a3) && (\JR::isStr($a4) || $a4 === null)) {
            return self::createNameValueIndexNodes_4_Document_String_int_String($a1, $a2, \JR::asInt($a3), $a4);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null) && (\JR::isA($a4, 'BasicArrayList') || $a4 === null)) {
            return self::createNameValueIndexNodes_4_Document_String_String_BasicArrayList($a1, $a2, \JR::dyn($a3), $a4);
        }
        return self::createNameValueIndexNodes_4_Document_String_int_String($a1, $a2, \JR::asInt($a3), $a4);
    }
    public static function createNodeWithValueNodes_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isA($a3, 'HashMap') || $a3 === null)) {
            return self::createNodeWithValueNodes_3_Document_String_HashMap($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null) && (\JR::isA($a2, 'Node') || $a2 === null) && (\JR::isA($a3, 'HashMap') || $a3 === null)) {
            return self::createNodeWithValueNodes_3_Document_Node_HashMap($a1, $a2, $a3);
        }
        return self::createNodeWithValueNodes_3_Document_String_HashMap($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_ModDomHelper(): void {
    \org\allbinary\data\tree\dom\ModDomHelper::jclinit();
}

