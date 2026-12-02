// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\data;

class TransformStoreDocument extends \org\allbinary\logic\visual\transform\data\TransformHttpRequestDocument {
    public dynamic $logUtil = null;
    public static bool $jci_TransformStoreDocument = false;

    public static function jclinit(): void {
        if (self::$jci_TransformStoreDocument) {
            return;
        }
        self::$jci_TransformStoreDocument = true;
    }

    public function initFields_TransformStoreDocument(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformStoreDocument_2(dynamic $pageContext, dynamic $weblisketSession): this {
        $this->jinit_TransformHttpRequestDocument_2($pageContext, $weblisketSession);
        $this->initFields_TransformStoreDocument();
        try {
            $storeName = $weblisketSession->getStoreName_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('Using Session StoreName: ' . \JR::s($storeName)), $this, $this->commonStrings->CONSTRUCTOR);
            }
            $this->getBaseNode_0()->appendChild_1(\org\allbinary\business\context\modules\storefront\StoreFrontViewFactory::getInstance_1($storeName)->toXmlNode_1($this->getDoc_0()));
            $this->getBaseNode_0()->appendChild_1((new \org\allbinary\logic\communication\http\request\RequestParams())->jinit_RequestParams_1($pageContext->getRequest_0())->toXmlNode_1($this->getDoc_0()));
        } catch (\Throwable $jxN70176) {
            $jcN70176 = \JR::caught($jxN70176);
            if (($jcN70176 is \java\lang\Exception)) {
                $e = $jcN70176;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70176;
            }
        }
        return $this;
    }
    public function jinit_TransformStoreDocument_1(dynamic $searchRequest): this {
        $this->jinit_TransformHttpRequestDocument_1($searchRequest);
        $this->initFields_TransformStoreDocument();
        try {
            $this->getBaseNode_0()->appendChild_1(\org\allbinary\business\context\modules\storefront\StoreFrontViewFactory::getInstance_1($searchRequest->getStoreFront_0()->getName_0())->toXmlNode_1($this->getDoc_0()));
            $this->getBaseNode_0()->appendChild_1($searchRequest->getParams_0()->getParamsNode_1($this->getDoc_0()));
        } catch (\Throwable $jxN70802) {
            $jcN70802 = \JR::caught($jxN70802);
            if (($jcN70802 is \java\lang\Exception)) {
                $e = $jcN70802;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70802;
            }
        }
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformStoreDocument(): void {
    \org\allbinary\logic\visual\transform\data\TransformStoreDocument::jclinit();
}

