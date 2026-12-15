// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class AbXslHelper extends \java\lang\Object_ {
    public static bool $jci_AbXslHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AbXslHelper) {
            return;
        }
        self::$jci_AbXslHelper = true;
        self::$instance = (new \org\allbinary\data\tree\dom\AbXslHelper())->jinit_AbXslHelper_0();
    }

    public function initFields_AbXslHelper(): this {
        return $this;
    }

    public function jinit_AbXslHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbXslHelper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function translate_2_AbFile_AbFile(dynamic $xslFile, dynamic $xmlFile): dynamic {
        return $this->translate_2($xslFile->getAbsolutePath_0(), $xmlFile->getAbsolutePath_0());
    }
    public function translate_2_AbPath_AbPath(dynamic $xslPath, dynamic $xmlPath): dynamic {
        return $this->translate_2($xslPath->getPath_0(), $xmlPath->getPath_0());
    }
    public function translate_2_String_String(dynamic $xsltFilePath, dynamic $xmlFilePath): dynamic {
        try {
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            return \JV::toString_0(\org\allbinary\data\tree\dom\XslHelper::getInstance_0()->translate_3((new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1($xsltFilePath), (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1($xmlFilePath), (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($outputStream)));
        } catch (\Throwable $jxN68498) {
            $jcN68498 = \JR::caught($jxN68498);
            if (($jcN68498 is \java\lang\Exception)) {
                $e = $jcN68498;
            throw \JR::t($e);
            } else {
                throw $jxN68498;
            }
        }
    }
    public function translate_2(dynamic $a1, dynamic $a2): dynamic {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return $this->translate_2_String_String($a1, $a2);
        }
        if ((\JR::isA($a1, 'AbFile') || $a1 === null) && (\JR::isA($a2, 'AbFile') || $a2 === null)) {
            return $this->translate_2_AbFile_AbFile($a1, $a2);
        }
        if ((\JR::isA($a1, 'AbPath') || $a1 === null) && (\JR::isA($a2, 'AbPath') || $a2 === null)) {
            return $this->translate_2_AbPath_AbPath($a1, $a2);
        }
        return $this->translate_2_String_String($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_AbXslHelper(): void {
    \org\allbinary\data\tree\dom\AbXslHelper::jclinit();
}

