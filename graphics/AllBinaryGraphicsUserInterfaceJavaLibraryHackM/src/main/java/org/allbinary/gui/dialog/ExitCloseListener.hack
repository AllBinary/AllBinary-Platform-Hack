// Generated Code Do Not Modify
namespace org\allbinary\gui\dialog;

class ExitCloseListener extends \java\lang\Object_ implements \org\allbinary\gui\dialog\CloseJDialogListenerInterface {
    public static bool $jci_ExitCloseListener = false;

    public static function jclinit(): void {
        if (self::$jci_ExitCloseListener) {
            return;
        }
        self::$jci_ExitCloseListener = true;
    }

    public function initFields_ExitCloseListener(): this {
        return $this;
    }
    public function jinit_ExitCloseListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ExitCloseListener();
        return $this;
    }
    public function onClose_0(): void {
        \java\lang\System::exit_1(-1);
    }
}

<<__DynamicallyCallable>>
function jclinit_ExitCloseListener(): void {
    \org\allbinary\gui\dialog\ExitCloseListener::jclinit();
}

