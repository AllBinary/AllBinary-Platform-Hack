// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class ProgressEndListener extends \java\lang\Object_ {
    public static bool $jci_ProgressEndListener = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ProgressEndListener) {
            return;
        }
        self::$jci_ProgressEndListener = true;
        self::$instance = (new \org\allbinary\graphics\canvas\transition\progress\ProgressEndListener())->jinit_ProgressEndListener_0();
    }

    public function initFields_ProgressEndListener(): this {
        return $this;
    }

    public function jinit_ProgressEndListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ProgressEndListener();
        return $this;
    }
    public function onEndEvent_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ProgressEndListener(): void {
    \org\allbinary\graphics\canvas\transition\progress\ProgressEndListener::jclinit();
}

