// Generated Code Do Not Modify
namespace org\allbinary\android\view;

class BaseViewWrapper extends \java\lang\Object_ {
    public static bool $jci_BaseViewWrapper = false;
    public static dynamic $NULL_VIEW_WRAPPER = null;

    public static function jclinit(): void {
        if (self::$jci_BaseViewWrapper) {
            return;
        }
        self::$jci_BaseViewWrapper = true;
        self::$NULL_VIEW_WRAPPER = (new \org\allbinary\android\view\BaseViewWrapper())->jinit_BaseViewWrapper_0();
    }

    public function initFields_BaseViewWrapper(): this {
        return $this;
    }

    public function jinit_BaseViewWrapper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseViewWrapper();
        return $this;
    }
    public function invalidate_0(): void {
    }
    public function postInvalidate_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseViewWrapper(): void {
    \org\allbinary\android\view\BaseViewWrapper::jclinit();
}

