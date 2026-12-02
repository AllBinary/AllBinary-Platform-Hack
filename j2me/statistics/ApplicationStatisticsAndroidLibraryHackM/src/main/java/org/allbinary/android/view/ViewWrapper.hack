// Generated Code Do Not Modify
namespace org\allbinary\android\view;

class ViewWrapper extends \org\allbinary\android\view\BaseViewWrapper {
    public dynamic $view = null;
    public static bool $jci_ViewWrapper = false;

    public static function jclinit(): void {
        if (self::$jci_ViewWrapper) {
            return;
        }
        self::$jci_ViewWrapper = true;
    }

    public function initFields_ViewWrapper(): this {
        return $this;
    }
    public function jinit_ViewWrapper_1(dynamic $view): this {
        $this->jinit_BaseViewWrapper_0();
        $this->initFields_ViewWrapper();
        $this->view = $view;
        return $this;
    }
    public function invalidate_0(): void {
        $this->view->invalidate_0();
    }
    public function postInvalidate_0(): void {
        $this->view->postInvalidate_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewWrapper(): void {
    \org\allbinary\android\view\ViewWrapper::jclinit();
}

