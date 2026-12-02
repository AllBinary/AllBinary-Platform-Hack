// Generated Code Do Not Modify
namespace org\allbinary\logic\control\search;

class TableSearchRequest extends \java\lang\Object_ {
    public dynamic $xslFile = null;
    public dynamic $pageName = null;
    public dynamic $contentType = null;
    public dynamic $keywords = null;
    public dynamic $searchParams = null;
    public static bool $jci_TableSearchRequest = false;

    public static function jclinit(): void {
        if (self::$jci_TableSearchRequest) {
            return;
        }
        self::$jci_TableSearchRequest = true;
    }

    public function initFields_TableSearchRequest(): this {
        return $this;
    }
    public function jinit_TableSearchRequest_4(dynamic $keywords, dynamic $searchParams, dynamic $xslFile, dynamic $contentType): this {
        $this->jinit_Object_0();
        $this->initFields_TableSearchRequest();
        $this->keywords = $keywords;
        $this->searchParams = $searchParams;
        $this->xslFile = $xslFile;
        $this->pageName = $this->pageName;
        $this->contentType = $contentType;
        return $this;
    }
    public function setKeywords_1(dynamic $value): void {
        $this->keywords = $value;
    }
    public function setParams_1(dynamic $searchParams): void {
        $this->searchParams = $searchParams;
    }
    public function setXslFile_1(dynamic $value): void {
        $this->xslFile = $value;
    }
    public function setFileBaseName_1(dynamic $value): void {
        $this->pageName = $value;
    }
    public function setContentType_1(dynamic $value): void {
        $this->contentType = $value;
    }
    public function getKeywords_0(): dynamic {
        return $this->keywords;
    }
    public function getParams_0(): dynamic {
        return $this->searchParams;
    }
    public function getXslFile_0(): dynamic {
        $path = ((\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH)) . \JR::s($this->xslFile));
        return $path;
    }
    public function getFileBaseName_0(): dynamic {
        return $this->pageName;
    }
    public function getContentType_0(): dynamic {
        return $this->contentType;
    }
    public function getFileBaseNameNode_1(dynamic $document): dynamic {
        return \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\logic\control\search\SearchData::$FILENAME, $this->getFileBaseName_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TableSearchRequest(): void {
    \org\allbinary\logic\control\search\TableSearchRequest::jclinit();
}

