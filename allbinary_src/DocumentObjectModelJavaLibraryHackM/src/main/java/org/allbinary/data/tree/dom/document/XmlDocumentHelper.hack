// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom\document;

class XmlDocumentHelper extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $INDENT_NUMBER = null;
    public int $indent = 0;
    public bool $ignoreDeclaration = false;
    public static bool $jci_XmlDocumentHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_XmlDocumentHelper) {
            return;
        }
        self::$jci_XmlDocumentHelper = true;
        self::$instance = (new \org\allbinary\data\tree\dom\document\XmlDocumentHelper())->jinit_XmlDocumentHelper_0();
    }

    public function initFields_XmlDocumentHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->INDENT_NUMBER = 'indent-number';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_XmlDocumentHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_XmlDocumentHelper();
        $this->init_2(4, true);
        return $this;
    }
    public function init_2(int $indent, bool $ignoreDeclaration): void {
        $this->indent = $indent;
        $this->ignoreDeclaration = $ignoreDeclaration;
    }
    public function createTransformer_2(int $indent, bool $ignoreDeclaration): dynamic {
        $booleanFactory = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0();
        $transformerFactory = \org\allbinary\data\tree\dom\XslHelper::getInstance_0()->newTransformerFactory_0();
        try {
            $transformerFactory->setAttribute_2($this->INDENT_NUMBER, $indent);
        } catch (\Throwable $jxN70650) {
            $jcN70650 = \JR::caught($jxN70650);
            if (($jcN70650 is \java\lang\IllegalArgumentException)) {
                $e = $jcN70650;
            } else {
                throw $jxN70650;
            }
        }
        $transformer = $transformerFactory->newTransformer_0();
        $transformer->setOutputProperty_2(\javax\xml\transform\OutputKeys::$ENCODING, \org\allbinary\logic\java\characters\CharacterSetData::getInstance_0()->UTF_8);
        $transformer->setOutputProperty_2(\javax\xml\transform\OutputKeys::$OMIT_XML_DECLARATION, ($ignoreDeclaration ? $booleanFactory->YES : $booleanFactory->NO));
        $transformer->setOutputProperty_2(\javax\xml\transform\OutputKeys::$INDENT, $booleanFactory->YES);
        return $transformer;
    }
    public function createTransformer_0(): dynamic {
        $currentIndent = 0;
        $currentIgnoreDeclaration = false;
        {
            $currentIndent = $this->indent;
            $currentIgnoreDeclaration = $this->ignoreDeclaration;
        }
        return $this->createTransformer_2($currentIndent, $currentIgnoreDeclaration);
    }
    public function format_1(dynamic $xmlString): dynamic {
        return $this->formatWithTransformer_2($xmlString, $this->createTransformer_0());
    }
    public function formatWithTransformer_2(dynamic $xmlString, dynamic $transformer): dynamic {
        $src = (new \org\xml\sax\InputSource())->jinit_InputSource_1((new \java\io\StringReader())->jinit_StringReader_1($xmlString));
        $document = \javax\xml\parsers\DocumentBuilderFactory::newInstance_0()->newDocumentBuilder_0()->parse_1($src);
        $out = (new \java\io\StringWriter())->jinit_StringWriter_0();
        $transformer->transform_2((new \javax\xml\transform\dom\DOMSource())->jinit_DOMSource_1($document), (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($out));
        return $out->toString_0();
    }
    public static function toString_1(dynamic $document): dynamic {
        try {
            $domSource = (new \javax\xml\transform\dom\DOMSource())->jinit_DOMSource_1($document);
            $byteArrayOutputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            $streamResult = (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($byteArrayOutputStream);
            $copyTransformerFactory = \org\allbinary\data\tree\dom\XslHelper::getInstance_0()->newTransformerFactory_0();
            $copyTransformer = $copyTransformerFactory->newTransformer_0();
            $copyTransformer->transform_2($domSource, $streamResult);
            return $byteArrayOutputStream->toString_0();
        } catch (\Throwable $jxN71767) {
            $jcN71767 = \JR::caught($jxN71767);
            if (($jcN71767 is \java\lang\Exception)) {
                $e = $jcN71767;
            throw \JR::t($e);
            } else {
                throw $jxN71767;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlDocumentHelper(): void {
    \org\allbinary\data\tree\dom\document\XmlDocumentHelper::jclinit();
}

