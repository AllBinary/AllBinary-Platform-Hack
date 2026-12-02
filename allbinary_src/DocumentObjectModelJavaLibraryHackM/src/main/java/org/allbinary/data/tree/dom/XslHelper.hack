// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class XslHelper extends \java\lang\Object_ {
    public static bool $jci_XslHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_XslHelper) {
            return;
        }
        self::$jci_XslHelper = true;
        self::$instance = (new \org\allbinary\data\tree\dom\XslHelper())->jinit_XslHelper_0();
    }

    public function initFields_XslHelper(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_XslHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_XslHelper();
        return $this;
    }
    public function translate_3_StreamSource_StreamSource_StreamResult(dynamic $xsltStreamSource, dynamic $xmlStreamSource, dynamic $streamResult): dynamic {
        try {
            $transformerFactory = \javax\xml\transform\TransformerFactory::newInstance_0();
            $transformer = $transformerFactory->newTransformer_1($xsltStreamSource);
            $transformer->transform_2($xmlStreamSource, $streamResult);
            return $streamResult->getOutputStream_0();
        } catch (\Throwable $jxN67905) {
            $jcN67905 = \JR::caught($jxN67905);
            if (($jcN67905 is \java\lang\Exception)) {
                $e = $jcN67905;
            throw \JR::t($e);
            } else {
                throw $jxN67905;
            }
        }
    }
    public function translate_4(dynamic $resolver, dynamic $xsltStreamSource, dynamic $xmlStreamSource, dynamic $streamResult): dynamic {
        try {
            $tFactory = \javax\xml\transform\TransformerFactory::newInstance_0();
            $tFactory->setURIResolver_1($resolver);
            $transformer = $tFactory->newTransformer_1($xsltStreamSource);
            $transformer->transform_2($xmlStreamSource, $streamResult);
            return $streamResult->getOutputStream_0();
        } catch (\Throwable $jxN68259) {
            $jcN68259 = \JR::caught($jxN68259);
            if (($jcN68259 is \java\lang\Exception)) {
                $e = $jcN68259;
            throw \JR::t($e);
            } else {
                throw $jxN68259;
            }
        }
    }
    public function translateTemplate_2(dynamic $templates, dynamic $xmlStreamSource): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            $streamResult = (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream);
            $templates->newTransformer_0()->transform_2($xmlStreamSource, $streamResult);
            return \JV::toString_0($streamResult->getOutputStream_0());
        } catch (\Throwable $jxN68672) {
            $jcN68672 = \JR::caught($jxN68672);
            if (($jcN68672 is \java\lang\Exception)) {
                $e = $jcN68672;
            throw \JR::t($e);
            } else {
                throw $jxN68672;
            }
        }
    }
    public function translate_2_StreamSource_Document(dynamic $xsltStreamSource, dynamic $xmlDocument): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            return $this->translate_3($xsltStreamSource, (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1((new \java\io\StringBufferInputStream())->jinit_StringBufferInputStream_1(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($xmlDocument))), (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream))->toString_0();
        } catch (\Throwable $jxN68997) {
            $jcN68997 = \JR::caught($jxN68997);
            if (($jcN68997 is \java\lang\Exception)) {
                $e = $jcN68997;
            throw \JR::t($e);
            } else {
                throw $jxN68997;
            }
        }
    }
    public function translate_2_StreamSource_StreamSource(dynamic $xsltStreamSource, dynamic $xmlStreamSource): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            return $this->translate_3($xsltStreamSource, $xmlStreamSource, (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream))->toString_0();
        } catch (\Throwable $jxN69304) {
            $jcN69304 = \JR::caught($jxN69304);
            if (($jcN69304 is \java\lang\Exception)) {
                $e = $jcN69304;
            throw \JR::t($e);
            } else {
                throw $jxN69304;
            }
        }
    }
    public function translate_3_URIResolver_StreamSource_StreamSource(dynamic $resolver, dynamic $xsltStreamSource, dynamic $xmlStreamSource): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            return $this->translate_4($resolver, $xsltStreamSource, $xmlStreamSource, (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream))->toString_0();
        } catch (\Throwable $jxN69562) {
            $jcN69562 = \JR::caught($jxN69562);
            if (($jcN69562 is \java\lang\Exception)) {
                $e = $jcN69562;
            throw \JR::t($e);
            } else {
                throw $jxN69562;
            }
        }
    }
    public function export_3(dynamic $outputFile, dynamic $xsltFilePath, dynamic $xmlDocument): void {
        try {
            $outputFile->createNewFile_0();
            $this->translate_3((new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1($xsltFilePath), (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1((new \java\io\StringBufferInputStream())->jinit_StringBufferInputStream_1(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($xmlDocument))), (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputFile));
        } catch (\Throwable $jxN69852) {
            $jcN69852 = \JR::caught($jxN69852);
            if (($jcN69852 is \java\lang\Exception)) {
                $e = $jcN69852;
            throw \JR::t($e);
            } else {
                throw $jxN69852;
            }
        }
    }
    public function translate_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if (\JR::isA($a1, 'StreamSource') && \JR::isA($a2, 'StreamSource') && \JR::isA($a3, 'StreamResult')) {
            return $this->translate_3_StreamSource_StreamSource_StreamResult($a1, $a2, $a3);
        }
        if (\JR::isA($a1, 'URIResolver') && \JR::isA($a2, 'StreamSource') && \JR::isA($a3, 'StreamSource')) {
            return $this->translate_3_URIResolver_StreamSource_StreamSource($a1, $a2, $a3);
        }
        return $this->translate_3_StreamSource_StreamSource_StreamResult($a1, $a2, $a3);
    }
    public function translate_2(dynamic $a1, dynamic $a2): dynamic {
        if (\JR::isA($a1, 'StreamSource') && \JR::isA($a2, 'Document')) {
            return $this->translate_2_StreamSource_Document($a1, $a2);
        }
        if (\JR::isA($a1, 'StreamSource') && \JR::isA($a2, 'StreamSource')) {
            return $this->translate_2_StreamSource_StreamSource($a1, $a2);
        }
        return $this->translate_2_StreamSource_Document($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_XslHelper(): void {
    \org\allbinary\data\tree\dom\XslHelper::jclinit();
}

