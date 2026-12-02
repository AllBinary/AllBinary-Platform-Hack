// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\style\theme;

class ThemeCustomizerView extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public dynamic $validationInterface = null;
    public static bool $jci_ThemeCustomizerView = false;

    public static function jclinit(): void {
        if (self::$jci_ThemeCustomizerView) {
            return;
        }
        self::$jci_ThemeCustomizerView = true;
    }

    public function initFields_ThemeCustomizerView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ThemeCustomizerView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_ThemeCustomizerView();
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this->validationInterface);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN69795) {
            $jcN69795 = \JR::caught($jxN69795);
            if (($jcN69795 is \java\lang\Exception)) {
                $e = $jcN69795;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69795;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ThemeCustomizerView(): void {
    \views\business\context\modules\storefront\customizer\includes\style\theme\ThemeCustomizerView::jclinit();
}

