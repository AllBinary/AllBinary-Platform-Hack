// Generated Code Do Not Modify
namespace org\allbinary\logic\control\search;

class SearchRequest extends \org\allbinary\business\context\AbContext {
    public dynamic $xslFile = null;
    public dynamic $pageName = null;
    public dynamic $contentType = null;
    public dynamic $searchParams = null;
    public dynamic $storeFront = null;
    public static bool $jci_SearchRequest = false;

    public static function jclinit(): void {
        if (self::$jci_SearchRequest) {
            return;
        }
        self::$jci_SearchRequest = true;
    }

    public function initFields_SearchRequest(): this {
        return $this;
    }
    public function jinit_SearchRequest_6(dynamic $storeFront, dynamic $searchParams, dynamic $xslFile, dynamic $contentType, dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_AbContext_2($propertiesHashMap, $pageContext);
        $this->initFields_SearchRequest();
        $this->storeFront = $storeFront;
        $this->searchParams = $searchParams;
        $this->xslFile = $xslFile;
        $this->pageName = $this->pageName;
        $this->contentType = $contentType;
        return $this;
    }
    public function setStoreFront_1(dynamic $storeFront): void {
        $this->storeFront = $storeFront;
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
    public function getStoreFront_0(): dynamic {
        return $this->storeFront;
    }
    public function getParams_0(): dynamic {
        return $this->searchParams;
    }
    public function getXslFile_0(): dynamic {
        return $this->xslFile;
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
function jclinit_SearchRequest(): void {
    \org\allbinary\logic\control\search\SearchRequest::jclinit();
}

