// Generated Code Do Not Modify
namespace views;

class HttpComponentView extends \org\allbinary\logic\visual\transform\info\TransformInfoHttpComposite implements \org\allbinary\logic\visual\transform\TransformInterface {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $domNodeInterfaceVector = null;
    public dynamic $transformDocumentInterface = null;
    public int $NO_TYPE = 0;
    public static bool $jci_HttpComponentView = false;

    public static function jclinit(): void {
        if (self::$jci_HttpComponentView) {
            return;
        }
        self::$jci_HttpComponentView = true;
    }

    public function initFields_HttpComponentView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        $this->NO_TYPE = 0;
        return $this;
    }
    public function jinit_HttpComponentView_1(dynamic $transformInfoInterface): this {
        $this->jinit_TransformInfoHttpComposite_1($transformInfoInterface);
        $this->initFields_HttpComponentView();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('View Name: ' . \JR::s($transformInfoInterface->getName_0())), $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->domNodeInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->setTransformDocumentInterface_1(\org\allbinary\logic\visual\transform\data\TransformHttpRequestDocumentFactory::getInstance_2($this->getPageContext_0(), $this->getWeblisketSession_0()));
        return $this;
    }
    public function getTypeId_0(): int {
        return $this->NO_TYPE;
    }
    public function getTransformDocumentInterface_0(): dynamic {
        return $this->transformDocumentInterface;
    }
    public function setTransformDocumentInterface_1(dynamic $transformDocumentInterface): void {
        $this->transformDocumentInterface = $transformDocumentInterface;
    }
    public function addDomNodeInterface_1(dynamic $domNodeInterface): void {
        $this->domNodeInterfaceVector->add_1($domNodeInterface);
    }
    public function toXmlDoc_0(): dynamic {
        try {
            $size = $this->domNodeInterfaceVector->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $domNodeInterface = $this->domNodeInterfaceVector->get_1($index);
                $this->transformDocumentInterface->getBaseNode_0()->appendChild_1($domNodeInterface->toXmlNode_1($this->transformDocumentInterface->getDoc_0()));
            }
            return $this->getTransformDocumentInterface_0()->getDoc_0();
        } catch (\Throwable $jxN72392) {
            $jcN72392 = \JR::caught($jxN72392);
            if (($jcN72392 is \java\lang\Exception)) {
                $e = $jcN72392;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlDoc()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72392;
            }
        }
    }
    public function getDoc_0(): dynamic {
        $document = $this->getTransformInfoInterface_0()->getDataDocument_0();
        $node = \org\allbinary\data\tree\dom\DomNodeHelper::getFirstChildElement_1($document);
        if (($node !== null)) {
            $dataNode = $this->getTransformDocumentInterface_0()->getDoc_0()->importNode_2($node, true);
            if (($dataNode !== null)) {
                $this->getTransformDocumentInterface_0()->getBaseNode_0()->appendChild_1($dataNode);
            }
        }
        return $this->getTransformDocumentInterface_0()->getDoc_0();
    }
    public function view_0(): dynamic {
        try {
            $this->toXmlDoc_0();
            $success = \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->getDoc_0());
            $result = (new \org\allbinary\logic\visual\transform\BasicTransformer())->jinit_BasicTransformer_2($this->abeClientInformation, $this->getTransformInfoInterface_0())->translate_1($success);
            return $result;
        } catch (\Throwable $jxN73227) {
            $jcN73227 = \JR::caught($jxN73227);
            if (($jcN73227 is \java\lang\Exception)) {
                $e = $jcN73227;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN73227;
            }
        }
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_HttpComponentView(): void {
    \views\HttpComponentView::jclinit();
}

