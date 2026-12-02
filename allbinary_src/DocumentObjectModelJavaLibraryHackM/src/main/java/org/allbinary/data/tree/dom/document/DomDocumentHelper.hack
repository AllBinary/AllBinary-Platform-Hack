// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom\document;

class DomDocumentHelper extends \java\lang\Object_ {
    public static bool $jci_DomDocumentHelper = false;

    public static function jclinit(): void {
        if (self::$jci_DomDocumentHelper) {
            return;
        }
        self::$jci_DomDocumentHelper = true;
    }

    public function initFields_DomDocumentHelper(): this {
        return $this;
    }
    public function jinit_DomDocumentHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DomDocumentHelper();
        return $this;
    }
    public static function init_0(): void {
        $commonPhoneStrings = \org\allbinary\string\CommonPhoneStrings::getInstance_0();
        \java\lang\System::setProperty_2('jdk.xml.maxElementDepth', $commonPhoneStrings->ZERO);
        \java\lang\System::setProperty_2('jdk.xml.xpathExprOpLimit', $commonPhoneStrings->ZERO);
        \java\lang\System::setProperty_2('jdk.xml.xpathTotalOpLimit', $commonPhoneStrings->ZERO);
        $LIMIT = '500000';
        \java\lang\System::setProperty_2('jdk.xml.maxGeneralEntitySizeLimit', $LIMIT);
        \java\lang\System::setProperty_2('jdk.xml.totalEntitySizeLimit', $LIMIT);
    }
    public static function create_0(): dynamic {
        try {
            $factory = \javax\xml\parsers\DocumentBuilderFactory::newInstance_0();
            $builder = $factory->newDocumentBuilder_0();
            $document = $builder->newDocument_0();
            return $document;
        } catch (\Throwable $jxN68839) {
            $jcN68839 = \JR::caught($jxN68839);
            if (($jcN68839 is \java\lang\Exception)) {
                $e = $jcN68839;
            return null;
            } else {
                throw $jxN68839;
            }
        }
    }
    public static function create_1_InputStream(dynamic $inputStream): dynamic {
        try {
            $factory = \javax\xml\parsers\DocumentBuilderFactory::newInstance_0();
            $builder = $factory->newDocumentBuilder_0();
            $document = $builder->parse_1($inputStream);
            return $document;
        } catch (\Throwable $jxN69064) {
            $jcN69064 = \JR::caught($jxN69064);
            if (($jcN69064 is \java\lang\Exception)) {
                $e = $jcN69064;
            throw \JR::t($e);
            } else {
                throw $jxN69064;
            }
        }
    }
    public static function create_1_String(dynamic $xmlString): dynamic {
        try {
            $factory = \javax\xml\parsers\DocumentBuilderFactory::newInstance_0();
            $builder = $factory->newDocumentBuilder_0();
            $document = $builder->parse_1((new \java\io\StringBufferInputStream())->jinit_StringBufferInputStream_1($xmlString));
            return $document;
        } catch (\Throwable $jxN69340) {
            $jcN69340 = \JR::caught($jxN69340);
            if (($jcN69340 is \java\lang\Exception)) {
                $e = $jcN69340;
            throw \JR::t($e);
            } else {
                throw $jxN69340;
            }
        }
    }
    public static function create_1(dynamic $a1): dynamic {
        if (\JR::isStr($a1)) {
            return self::create_1_String($a1);
        }
        if (\JR::isA($a1, 'InputStream')) {
            return self::create_1_InputStream($a1);
        }
        return self::create_1_String($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_DomDocumentHelper(): void {
    \org\allbinary\data\tree\dom\document\DomDocumentHelper::jclinit();
}

