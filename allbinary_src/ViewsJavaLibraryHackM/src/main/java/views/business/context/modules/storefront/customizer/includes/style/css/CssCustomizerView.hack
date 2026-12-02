// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\style\css;

class CssCustomizerView extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public dynamic $styleValidationInterface = null;
    public static bool $jci_CssCustomizerView = false;

    public static function jclinit(): void {
        if (self::$jci_CssCustomizerView) {
            return;
        }
        self::$jci_CssCustomizerView = true;
    }

    public function initFields_CssCustomizerView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CssCustomizerView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_CssCustomizerView();
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this->styleValidationInterface);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN69804) {
            $jcN69804 = \JR::caught($jxN69804);
            if (($jcN69804 is \java\lang\Exception)) {
                $e = $jcN69804;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69804;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CssCustomizerView(): void {
    \views\business\context\modules\storefront\customizer\includes\style\css\CssCustomizerView::jclinit();
}

