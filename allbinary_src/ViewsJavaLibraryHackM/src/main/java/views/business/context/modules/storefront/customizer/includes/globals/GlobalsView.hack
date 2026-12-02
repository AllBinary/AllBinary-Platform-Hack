// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\globals;

class GlobalsView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $globalsValidation = null;
    public static bool $jci_GlobalsView = false;

    public static function jclinit(): void {
        if (self::$jci_GlobalsView) {
            return;
        }
        self::$jci_GlobalsView = true;
    }

    public function initFields_GlobalsView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_GlobalsView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_GlobalsView();
        $this->globalsValidation = (new \org\allbinary\logic\visual\transform\template\customizer\includes\globals\GlobalsValidation())->jinit_GlobalsValidation_1($this->getWeblisketSession_0()->getStoreName_0());
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this->globalsValidation);
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            return $this->globalsValidation->toXmlNode_1($document);
        } catch (\Throwable $jxN70782) {
            $jcN70782 = \JR::caught($jxN70782);
            if (($jcN70782 is \java\lang\Exception)) {
                $e = $jcN70782;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70782;
            }
        }
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN71054) {
            $jcN71054 = \JR::caught($jxN71054);
            if (($jcN71054 is \java\lang\Exception)) {
                $e = $jcN71054;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71054;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GlobalsView(): void {
    \views\business\context\modules\storefront\customizer\includes\globals\GlobalsView::jclinit();
}

