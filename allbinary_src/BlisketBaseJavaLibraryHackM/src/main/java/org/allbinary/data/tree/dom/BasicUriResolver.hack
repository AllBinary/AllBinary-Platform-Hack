// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class BasicUriResolver extends \java\lang\Object_ implements \javax\xml\transform\URIResolver {
    public dynamic $logUtil = null;
    public dynamic $uriResolverStrings = null;
    public dynamic $extension = null;
    public static bool $jci_BasicUriResolver = false;

    public static function jclinit(): void {
        if (self::$jci_BasicUriResolver) {
            return;
        }
        self::$jci_BasicUriResolver = true;
    }

    public function initFields_BasicUriResolver(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->uriResolverStrings = \org\allbinary\data\tree\dom\URIResolverStrings::getInstance_0();
        return $this;
    }
    public function jinit_BasicUriResolver_1(dynamic $extension): this {
        $this->jinit_Object_0();
        $this->initFields_BasicUriResolver();
        $this->extension = $extension;
        return $this;
    }
    public function getExtension_0(): dynamic {
        return $this->extension;
    }
    public function resolve_2(dynamic $href, dynamic $base): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getMainPath_0());
            $stringBuffer->append_1(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH);
            $stringBuffer->append_1($href);
            $abPath = (new \org\allbinary\logic\io\path\AbFilePath())->jinit_AbFilePath_1($stringBuffer->toString_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XMLLOGGING)) {
                $stringBuffer->delete_2(0, $stringBuffer->length_0());
                $stringBuffer->append_1($this->uriResolverStrings->ATTEMPT);
                $stringBuffer->append_1($href);
                $stringBuffer->append_1($this->uriResolverStrings->BASE);
                $stringBuffer->append_1($base);
                $stringBuffer->append_1($this->uriResolverStrings->NEW_PATH);
                $stringBuffer->append_1($abPath->toString_0());
                $stringBuffer->append_1($this->uriResolverStrings->NOTE);
                $stringBuffer->append_1(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH);
                $stringBuffer->append_1($this->uriResolverStrings->URL_GLOBAL);
                $stringBuffer->append_1($this->uriResolverStrings->REQUIRED_EXTENSION);
                $stringBuffer->append_1($this->extension);
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->uriResolverStrings->RESOLVE);
            }
            return (new \javax\xml\transform\stream\StreamSource())->jinit_StreamSource_1((new \org\allbinary\logic\control\crypt\file\CryptFileReader())->jinit_CryptFileReader_2(\org\allbinary\logic\visual\transform\info\template\TransformInfoTemplateData::getInstance_0()->UNCRYPTED_EXTENSION, \org\allbinary\logic\visual\transform\info\template\TransformInfoTemplateData::getInstance_0()->ENCRYPTED_EXTENSION)->getInputStream_1($abPath));
        } catch (\Throwable $jxN69749) {
            $jcN69749 = \JR::caught($jxN69749);
            if (($jcN69749 is \javax\xml\transform\TransformerException)) {
                $e = $jcN69749;
            throw \JR::t($e);
            } else if (($jcN69749 is \java\lang\Exception)) {
                $e = $jcN69749;
            throw \JR::t((new \javax\xml\transform\TransformerException())->jinit_TransformerException_1($e));
            } else {
                throw $jxN69749;
            }
        }
    }
    public function toString_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getMainPath_0());
            $stringBuffer->append_1(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH);
            $stringBuffer->append_1($this->uriResolverStrings->IMPORT_URL);
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70881) {
            $jcN70881 = \JR::caught($jxN70881);
            if (($jcN70881 is \java\lang\Exception)) {
                $e = $jcN70881;
            return 'BasicUriResolver - Does not work without webapp path should be changed';
            } else {
                throw $jxN70881;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicUriResolver(): void {
    \org\allbinary\data\tree\dom\BasicUriResolver::jclinit();
}

