// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\data;

class TransformHttpRequestDocument extends \java\lang\Object_ implements \org\allbinary\logic\visual\transform\data\TransformDocumentInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $baseNode = null;
    public dynamic $document = null;
    public static bool $jci_TransformHttpRequestDocument = false;
    public static dynamic $language = 'en';
    public static dynamic $local = 'US';

    public static function jclinit(): void {
        if (self::$jci_TransformHttpRequestDocument) {
            return;
        }
        self::$jci_TransformHttpRequestDocument = true;
    }

    public function initFields_TransformHttpRequestDocument(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_TransformHttpRequestDocument_2(dynamic $pageContext, dynamic $weblisketSession): this {
        $this->jinit_Object_0();
        $this->initFields_TransformHttpRequestDocument();
        try {
            $contentType = \org\allbinary\logic\communication\http\AcceptableResponseGenerator::getInstance_0()->get_1($pageContext->getRequest_0());
            $this->document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
            $contentTypeNode = $this->document->createElement_1($contentType);
            $languageTypeNode = $this->document->createElement_1(self::$language);
            $localTypeNode = $this->document->createElement_1(self::$local);
            $this->baseNode = $localTypeNode;
            $languageTypeNode->appendChild_1($localTypeNode);
            $contentTypeNode->appendChild_1($languageTypeNode);
            $this->document->appendChild_1($contentTypeNode);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->putF_3($this->log_0(), $this, $this->commonStrings->CONSTRUCTOR);
            }
        } catch (\Throwable $jxN70888) {
            $jcN70888 = \JR::caught($jxN70888);
            if (($jcN70888 is \java\lang\Exception)) {
                $e = $jcN70888;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70888;
            }
        }
        return $this;
    }
    public function jinit_TransformHttpRequestDocument_1(dynamic $searchRequest): this {
        $this->jinit_Object_0();
        $this->initFields_TransformHttpRequestDocument();
        try {
            $contentType = $searchRequest->getContentType_0();
            $this->document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
            $contentTypeNode = $this->document->createElement_1($contentType);
            $languageTypeNode = $this->document->createElement_1(self::$language);
            $localTypeNode = $this->document->createElement_1(self::$local);
            $this->baseNode = $localTypeNode;
            $languageTypeNode->appendChild_1($localTypeNode);
            $contentTypeNode->appendChild_1($languageTypeNode);
            $this->document->appendChild_1($contentTypeNode);
        } catch (\Throwable $jxN71684) {
            $jcN71684 = \JR::caught($jxN71684);
            if (($jcN71684 is \java\lang\Exception)) {
                $e = $jcN71684;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71684;
            }
        }
        return $this;
    }
    public function getBaseNode_0(): dynamic {
        return $this->baseNode;
    }
    public function getDoc_0(): dynamic {
        return $this->document;
    }
    public function log_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        if (($this->baseNode !== null)) {
            $stringBuffer->append_1('BaseNode: ');
            $stringBuffer->append_1($this->baseNode->getNodeName_0());
        } else {
            $stringBuffer->append_1('Log-Error: BaseNode is Null');
        }
        $stringBuffer->append_1("\nDocument: ");
        $stringBuffer->append_1(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->document));
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformHttpRequestDocument(): void {
    \org\allbinary\logic\visual\transform\data\TransformHttpRequestDocument::jclinit();
}

