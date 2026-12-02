// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\generic\page;

class PageView extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public static bool $jci_PageView = false;

    public static function jclinit(): void {
        if (self::$jci_PageView) {
            return;
        }
        self::$jci_PageView = true;
    }

    public function initFields_PageView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PageView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_PageView();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('View Name: ' . \JR::s($transformInfoInterface->getName_0())), $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function view_0(): dynamic {
        try {
            return parent::view_0();
        } catch (\Throwable $jxN69649) {
            $jcN69649 = \JR::caught($jxN69649);
            if (($jcN69649 is \java\lang\Exception)) {
                $e = $jcN69649;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69649;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PageView(): void {
    \views\business\context\modules\storefront\customizer\generic\page\PageView::jclinit();
}

