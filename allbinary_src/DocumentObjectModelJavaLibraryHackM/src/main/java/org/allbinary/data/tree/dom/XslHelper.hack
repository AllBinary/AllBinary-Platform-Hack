// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class XslHelper extends \java\lang\Object_ {
    public dynamic $processor = null;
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
        $this->processor = \org\allbinary\data\tree\dom\XslHelper_Processor::$JAXP;
        return $this;
    }
    public function getProcessor_0(): dynamic {
        return $this->processor;
    }
    public function setProcessor_1(dynamic $processor): void {
        $this->processor = \java\util\Objects::requireNonNull_1($processor);
    }
    public function newTransformerFactory_0(): dynamic {
        return $this->processor->newTransformerFactory_0();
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
            $transformerFactory = $this->newTransformerFactory_0();
            $transformer = $transformerFactory->newTransformer_1($xsltStreamSource);
            $transformer->transform_2($xmlStreamSource, $streamResult);
            return $streamResult->getOutputStream_0();
        } catch (\Throwable $jxN72331) {
            $jcN72331 = \JR::caught($jxN72331);
            if (($jcN72331 is \java\lang\Exception)) {
                $e = $jcN72331;
            throw \JR::t($e);
            } else {
                throw $jxN72331;
            }
        }
    }
    public function translate_4(dynamic $resolver, dynamic $xsltStreamSource, dynamic $xmlStreamSource, dynamic $streamResult): dynamic {
        try {
            $tFactory = $this->newTransformerFactory_0();
            $tFactory->setURIResolver_1($resolver);
            $transformer = $tFactory->newTransformer_1($xsltStreamSource);
            $transformer->transform_2($xmlStreamSource, $streamResult);
            return $streamResult->getOutputStream_0();
        } catch (\Throwable $jxN72671) {
            $jcN72671 = \JR::caught($jxN72671);
            if (($jcN72671 is \java\lang\Exception)) {
                $e = $jcN72671;
            throw \JR::t($e);
            } else {
                throw $jxN72671;
            }
        }
    }
    public function translateTemplate_2(dynamic $templates, dynamic $xmlStreamSource): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            $streamResult = (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream);
            $templates->newTransformer_0()->transform_2($xmlStreamSource, $streamResult);
            return \JV::toString_0($streamResult->getOutputStream_0());
        } catch (\Throwable $jxN73070) {
            $jcN73070 = \JR::caught($jxN73070);
            if (($jcN73070 is \java\lang\Exception)) {
                $e = $jcN73070;
            throw \JR::t($e);
            } else {
                throw $jxN73070;
            }
        }
    }
    public function translate_2_StreamSource_Document(dynamic $xsltStreamSource, dynamic $xmlDocument): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            return $this->translate_3($xsltStreamSource, (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1((new \java\io\StringBufferInputStream())->jinit_StringBufferInputStream_1(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($xmlDocument))), (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream))->toString_0();
        } catch (\Throwable $jxN73395) {
            $jcN73395 = \JR::caught($jxN73395);
            if (($jcN73395 is \java\lang\Exception)) {
                $e = $jcN73395;
            throw \JR::t($e);
            } else {
                throw $jxN73395;
            }
        }
    }
    public function translate_2_StreamSource_StreamSource(dynamic $xsltStreamSource, dynamic $xmlStreamSource): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            return $this->translate_3($xsltStreamSource, $xmlStreamSource, (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream))->toString_0();
        } catch (\Throwable $jxN73702) {
            $jcN73702 = \JR::caught($jxN73702);
            if (($jcN73702 is \java\lang\Exception)) {
                $e = $jcN73702;
            throw \JR::t($e);
            } else {
                throw $jxN73702;
            }
        }
    }
    public function translate_3_URIResolver_StreamSource_StreamSource(dynamic $resolver, dynamic $xsltStreamSource, dynamic $xmlStreamSource): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            return $this->translate_4($resolver, $xsltStreamSource, $xmlStreamSource, (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream))->toString_0();
        } catch (\Throwable $jxN73960) {
            $jcN73960 = \JR::caught($jxN73960);
            if (($jcN73960 is \java\lang\Exception)) {
                $e = $jcN73960;
            throw \JR::t($e);
            } else {
                throw $jxN73960;
            }
        }
    }
    public function export_3(dynamic $outputFile, dynamic $xsltFilePath, dynamic $xmlDocument): void {
        try {
            $outputFile->createNewFile_0();
            $this->translate_3((new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1($xsltFilePath), (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1((new \java\io\StringBufferInputStream())->jinit_StringBufferInputStream_1(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($xmlDocument))), (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputFile));
        } catch (\Throwable $jxN74250) {
            $jcN74250 = \JR::caught($jxN74250);
            if (($jcN74250 is \java\lang\Exception)) {
                $e = $jcN74250;
            throw \JR::t($e);
            } else {
                throw $jxN74250;
            }
        }
    }
    public function translate_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if ((\JR::isA($a1, 'StreamSource') || $a1 === null) && (\JR::isA($a2, 'StreamSource') || $a2 === null) && (\JR::isA($a3, 'StreamResult') || $a3 === null)) {
            return $this->translate_3_StreamSource_StreamSource_StreamResult($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'URIResolver') || $a1 === null) && (\JR::isA($a2, 'StreamSource') || $a2 === null) && (\JR::isA($a3, 'StreamSource') || $a3 === null)) {
            return $this->translate_3_URIResolver_StreamSource_StreamSource($a1, $a2, $a3);
        }
        return $this->translate_3_StreamSource_StreamSource_StreamResult($a1, $a2, $a3);
    }
    public function translate_2(dynamic $a1, dynamic $a2): dynamic {
        if ((\JR::isA($a1, 'StreamSource') || $a1 === null) && (\JR::isA($a2, 'Document') || $a2 === null)) {
            return $this->translate_2_StreamSource_Document($a1, $a2);
        }
        if ((\JR::isA($a1, 'StreamSource') || $a1 === null) && (\JR::isA($a2, 'StreamSource') || $a2 === null)) {
            return $this->translate_2_StreamSource_StreamSource($a1, $a2);
        }
        return $this->translate_2_StreamSource_Document($a1, $a2);
    }
}

class XslHelper_Processor extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $factory = null;
    public static bool $jci_XslHelper_Processor = false;
    public static dynamic $QUIXSLT_FACTORY_PROPERTY = 'allbinary.xslt.quixslt.factory';
    public static dynamic $GAE = null;
    public static dynamic $JAXP = null;
    public static dynamic $JDK_XSLTC = null;
    public static dynamic $SAXON = null;
    public static dynamic $XALAN = null;
    public static dynamic $QUIXSLT = null;

    public static function jclinit(): void {
        if (self::$jci_XslHelper_Processor) {
            return;
        }
        self::$jci_XslHelper_Processor = true;
            self::$GAE = self::named_2('GAE', 'org.apache.xalan.processor.TransformerFactoryImpl');
            self::$JAXP = (new \org\allbinary\data\tree\dom\XslHelper_Processor())->jinit_XslHelper_Processor_2('JAXP', /* Otherwise - expression - MethodReferenceExpr */);
            self::$JDK_XSLTC = self::named_2('JDK_XSLTC', 'com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl');
            self::$SAXON = self::named_2('SAXON', 'net.sf.saxon.TransformerFactoryImpl');
            self::$XALAN = self::named_2('XALAN', 'org.apache.xalan.xsltc.trax.TransformerFactoryImpl');
            self::$QUIXSLT = (new \org\allbinary\data\tree\dom\XslHelper_Processor())->jinit_XslHelper_Processor_2('QUIXSLT', /* Otherwise - expression - MethodReferenceExpr */);
    }

    public function initFields_XslHelper_Processor(): this {
        return $this;
    }
        public function jinit_XslHelper_Processor_2(dynamic $name, dynamic $factory): this {
            $this->jinit_Object_0();
            $this->initFields_XslHelper_Processor();
            $this->name = $name;
            $this->factory = $factory;
            return $this;
        }
        public static function named_2(dynamic $name, dynamic $factoryClass): dynamic {
            return (new \org\allbinary\data\tree\dom\XslHelper_Processor())->jinit_XslHelper_Processor_2($name, /* Otherwise - expression - LambdaExpr */);
        }
        public static function loadFactory_1(dynamic $factoryClass): dynamic {
            return \javax\xml\transform\TransformerFactory::newInstance_2($factoryClass, \java\lang\Thread::currentThread_0()->getContextClassLoader_0());
        }
        public static function newQuiXsltFactory_0(): dynamic {
            $factoryClass = \JS::trim_0(\java\lang\System::getProperty_2(self::$QUIXSLT_FACTORY_PROPERTY, ''));
            if (\JS::isEmpty_0($factoryClass)) {
                throw \JR::t((new \javax\xml\transform\TransformerFactoryConfigurationError())->jinit_TransformerFactoryConfigurationError_1((('QuiXSLT requires a JAXP adapter on the classpath. Set ' . \JR::s(self::$QUIXSLT_FACTORY_PROPERTY)) . ' to its TransformerFactory class name.')));
            }
            return self::loadFactory_1($factoryClass);
        }
        public function newTransformerFactory_0(): dynamic {
            return $this->factory->get_0();
        }
        public function toString_0(): dynamic {
            return $this->name;
        }
}

class XslHelper_TemplatesCache extends \java\lang\Object_ {
    public dynamic $resolver = null;
    public dynamic $processor = null;
    public dynamic $templates = null;
    public static bool $jci_XslHelper_TemplatesCache = false;

    public static function jclinit(): void {
        if (self::$jci_XslHelper_TemplatesCache) {
            return;
        }
        self::$jci_XslHelper_TemplatesCache = true;
    }

    public function initFields_XslHelper_TemplatesCache(): this {
        return $this;
    }
        public function jinit_XslHelper_TemplatesCache_1(dynamic $resolver): this {
            $this->jinit_Object_0();
            $this->initFields_XslHelper_TemplatesCache();
            $this->resolver = $resolver;
            return $this;
        }
        public function get_1(dynamic $stylesheet): dynamic {
            $selected = \org\allbinary\data\tree\dom\XslHelper::getInstance_0()->getProcessor_0();
            if ((($this->templates === null) || ($this->processor !== $selected))) {
                $factory = $selected->newTransformerFactory_0();
                $factory->setURIResolver_1($this->resolver);
                $this->templates = $factory->newTemplates_1($stylesheet->call_0());
                $this->processor = $selected;
            }
            return $this->templates;
        }
}

<<__DynamicallyCallable>>
function jclinit_XslHelper(): void {
    \org\allbinary\data\tree\dom\XslHelper::jclinit();
    \org\allbinary\data\tree\dom\XslHelper_Processor::jclinit();
    \org\allbinary\data\tree\dom\XslHelper_TemplatesCache::jclinit();
}

