// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\hedges\header;

class TopBarView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $heading = null;
    public static bool $jci_TopBarView = false;

    public static function jclinit(): void {
        if (self::$jci_TopBarView) {
            return;
        }
        self::$jci_TopBarView = true;
    }

    public function initFields_TopBarView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TopBarView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_TopBarView();
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this);
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            return $this->heading->toXmlNode_1($document);
        } catch (\Throwable $jxN70545) {
            $jcN70545 = \JR::caught($jxN70545);
            if (($jcN70545 is \java\lang\Exception)) {
                $e = $jcN70545;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70545;
            }
        }
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN70817) {
            $jcN70817 = \JR::caught($jxN70817);
            if (($jcN70817 is \java\lang\Exception)) {
                $e = $jcN70817;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70817;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TopBarView(): void {
    \views\business\context\modules\storefront\customizer\hedges\header\TopBarView::jclinit();
}

