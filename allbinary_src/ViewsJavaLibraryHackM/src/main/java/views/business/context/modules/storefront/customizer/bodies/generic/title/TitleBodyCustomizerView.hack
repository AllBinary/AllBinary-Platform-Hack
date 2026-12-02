// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\bodies\generic\title;

class TitleBodyCustomizerView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $titleBody = null;
    public static bool $jci_TitleBodyCustomizerView = false;
    public static dynamic $NAME = 'None';

    public static function jclinit(): void {
        if (self::$jci_TitleBodyCustomizerView) {
            return;
        }
        self::$jci_TitleBodyCustomizerView = true;
    }

    public function initFields_TitleBodyCustomizerView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TitleBodyCustomizerView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_TitleBodyCustomizerView();
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this->titleBody);
        $this->addDomNodeInterface_1($this);
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $pageName = \org\allbinary\logic\visual\transform\template\util\TransformTemplateCustomizerUtil::getInstance_0()->getPageNameHack_2($this->getTransformInfoInterface_0()->getName_0(), $this->getWeblisketSession_0()->getStoreName_0());
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($pageName)) {
            $pageName = self::$NAME;
        }
        return \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\page\PageData::getInstance_0()->NAME, $pageName);
    }
    public function view_0(): dynamic {
        try {
            $success = \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->getDoc_0());
            $result = (new \org\allbinary\logic\visual\transform\StoreTransformer())->jinit_StoreTransformer_2($this->abeClientInformation, $this->getTransformInfoInterface_0())->translate_1($success);
            return \org\apache\commons\lang3\StringEscapeUtils::unescapeHtml3_1($result);
        } catch (\Throwable $jxN72176) {
            $jcN72176 = \JR::caught($jxN72176);
            if (($jcN72176 is \java\lang\Exception)) {
                $e = $jcN72176;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72176;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleBodyCustomizerView(): void {
    \views\business\context\modules\storefront\customizer\bodies\generic\title\TitleBodyCustomizerView::jclinit();
}

