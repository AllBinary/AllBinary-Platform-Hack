// Generated Code Do Not Modify
namespace org\allbinary\view;

class NullEmulatorView extends \java\lang\Object_ implements \org\allbinary\view\EmulatorViewInterface {
    public static bool $jci_NullEmulatorView = false;
    public static dynamic $NULL_EMULATOR_VIEW = null;

    public static function jclinit(): void {
        if (self::$jci_NullEmulatorView) {
            return;
        }
        self::$jci_NullEmulatorView = true;
        self::$NULL_EMULATOR_VIEW = (new \org\allbinary\view\NullEmulatorView())->jinit_NullEmulatorView_0();
    }

    public function initFields_NullEmulatorView(): this {
        return $this;
    }

    public function jinit_NullEmulatorView_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullEmulatorView();
        return $this;
    }
    public function setMidlet_1(dynamic $midlet): void {
    }
    public function onEmulatorInitComplete_1(dynamic $midletActivity): void {
    }
    public function onSetDisplayable_1(dynamic $displayable): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullEmulatorView(): void {
    \org\allbinary\view\NullEmulatorView::jclinit();
}

