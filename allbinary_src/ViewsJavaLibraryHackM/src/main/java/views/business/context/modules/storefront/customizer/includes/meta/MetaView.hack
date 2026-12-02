// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\meta;

class MetaView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $metasValidation = null;
    public static bool $jci_MetaView = false;

    public static function jclinit(): void {
        if (self::$jci_MetaView) {
            return;
        }
        self::$jci_MetaView = true;
    }

    public function initFields_MetaView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_MetaView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_MetaView();
        $this->metasValidation = (new \org\allbinary\logic\visual\transform\template\customizer\includes\meta\MetasValidation())->jinit_MetasValidation_1($this->getWeblisketSession_0()->getStoreName_0());
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this->metasValidation);
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            return $this->metasValidation->toXmlNode_1($document);
        } catch (\Throwable $jxN70787) {
            $jcN70787 = \JR::caught($jxN70787);
            if (($jcN70787 is \java\lang\Exception)) {
                $e = $jcN70787;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70787;
            }
        }
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN71059) {
            $jcN71059 = \JR::caught($jxN71059);
            if (($jcN71059 is \java\lang\Exception)) {
                $e = $jcN71059;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71059;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MetaView(): void {
    \views\business\context\modules\storefront\customizer\includes\meta\MetaView::jclinit();
}

