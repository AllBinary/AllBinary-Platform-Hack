// Generated Code Do Not Modify
namespace views;

class CustomUriTransformView extends \java\lang\Object_ implements \org\allbinary\logic\visual\transform\TransformInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $abeClientInformation = null;
    public dynamic $transformInfoInterface = null;
    public dynamic $transformDocumentInterface = null;
    public int $NO_TYPE = 0;
    public static bool $jci_CustomUriTransformView = false;

    public static function jclinit(): void {
        if (self::$jci_CustomUriTransformView) {
            return;
        }
        self::$jci_CustomUriTransformView = true;
    }

    public function initFields_CustomUriTransformView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        $this->NO_TYPE = 0;
        return $this;
    }
    public function jinit_CustomUriTransformView_1(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_CustomUriTransformView();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('View Name: ' . \JR::s($transformInfoInterface->getName_0())), $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->setTransformInfoInterface_1($transformInfoInterface);
        $this->setTransformDocumentInterface_1(\org\allbinary\logic\visual\transform\data\TransformDocumentFactory::getInstance_0());
        return $this;
    }
    public function getTypeId_0(): int {
        return $this->NO_TYPE;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return $this->transformInfoInterface;
    }
    public function setTransformInfoInterface_1(dynamic $transformInfoInterface): void {
        $this->transformInfoInterface = $transformInfoInterface;
    }
    public function getTransformDocumentInterface_0(): dynamic {
        return $this->transformDocumentInterface;
    }
    public function setTransformDocumentInterface_1(dynamic $transformDocumentInterface): void {
        $this->transformDocumentInterface = $transformDocumentInterface;
    }
    public function toXmlDoc_0(): dynamic {
        return $this->transformDocumentInterface->getDoc_0();
    }
    public function getDoc_0(): dynamic {
        $document = $this->getTransformInfoInterface_0()->getDataDocument_0();
        $dataNode = $this->getTransformDocumentInterface_0()->getDoc_0()->importNode_2($document->getFirstChild_0(), true);
        if (($dataNode !== null)) {
            $this->getTransformDocumentInterface_0()->getBaseNode_0()->appendChild_1($dataNode);
        }
        return $this->getTransformDocumentInterface_0()->getDoc_0();
    }
    public function view_0(): dynamic {
        try {
            $success = \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->getDoc_0());
            $result = (new \org\allbinary\logic\visual\transform\TransformInfoCustomUriTransformer())->jinit_TransformInfoCustomUriTransformer_2($this->abeClientInformation, $this->getTransformInfoInterface_0())->translate_1($success);
            return $result;
        } catch (\Throwable $jxN72058) {
            $jcN72058 = \JR::caught($jxN72058);
            if (($jcN72058 is \java\lang\Exception)) {
                $e = $jcN72058;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72058;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomUriTransformView(): void {
    \views\CustomUriTransformView::jclinit();
}

