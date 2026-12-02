// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform;

class AbTransformer extends \java\lang\Object_ implements \org\allbinary\logic\visual\transform\BasicTransformerInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $transformInfoInterface = null;
    public dynamic $inputStream = null;
    public dynamic $uriResolver = null;
    public static bool $jci_AbTransformer = false;

    public static function jclinit(): void {
        if (self::$jci_AbTransformer) {
            return;
        }
        self::$jci_AbTransformer = true;
    }

    public function initFields_AbTransformer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_AbTransformer_1(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_AbTransformer();
        $this->transformInfoInterface = $transformInfoInterface;
        return $this;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return $this->transformInfoInterface;
    }
    public function setInputStream_1(dynamic $inputStream): void {
        $this->inputStream = $inputStream;
    }
    public function setURIResolver_1(dynamic $uriResolver): void {
        $this->uriResolver = $uriResolver;
    }
    public function getInputStream_0(): dynamic {
        return $this->inputStream;
    }
    public function getURIResolver_0(): dynamic {
        return $this->uriResolver;
    }
    public function getStreamSource_0(): dynamic {
        return (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1($this->getInputStream_0());
    }
    public function translate_1(dynamic $xmlDocumentStr): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XMLLOGGING)) {
                $this->logUtil->putF_3(("xml: \n" . \JR::s($xmlDocumentStr)), $this, 'translate(String xmlDocumentStr)');
            }
            if (($this->getURIResolver_0() === null)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No URIResolver'));
            }
            $result = \org\allbinary\data\tree\dom\XslHelper::getInstance_0()->translate_3($this->getURIResolver_0(), (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1($this->getInputStream_0()), (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1((new \java\io\StringBufferInputStream())->jinit_StringBufferInputStream_1($xmlDocumentStr)));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGING)) {
                $this->logUtil->putF_3(('translated xml: ' . \JR::s($result)), $this, 'translate(String xmlDocumentStr)');
            }
            $transformInfoObjectConfigGeneratorInterface = \org\allbinary\logic\visual\transform\info\objectConfig\generator\TransformInfoObjectConfigGeneratorFactory::getInstance_0()->getInstance_1($this->getTransformInfoInterface_0());
            return $transformInfoObjectConfigGeneratorInterface->process_1($result);
        } catch (\Throwable $jxN71225) {
            $jcN71225 = \JR::caught($jxN71225);
            if (($jcN71225 is \java\lang\Exception)) {
                $e = $jcN71225;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->transformInfoInterface->log_0(), $this, 'translate(document)', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71225;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbTransformer(): void {
    \org\allbinary\logic\visual\transform\AbTransformer::jclinit();
}

