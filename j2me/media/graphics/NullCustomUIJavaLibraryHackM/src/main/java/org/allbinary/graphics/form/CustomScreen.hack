// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class CustomScreen extends \org\allbinary\graphics\form\CustomDisplayable {
    public static bool $jci_CustomScreen = false;

    public static function jclinit(): void {
        if (self::$jci_CustomScreen) {
            return;
        }
        self::$jci_CustomScreen = true;
    }

    public function initFields_CustomScreen(): this {
        return $this;
    }

    public function jinit_CustomScreen_0(): this {
        $this->jinit_CustomDisplayable_0();
        $this->initFields_CustomScreen();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomScreen(): void {
    \org\allbinary\graphics\form\CustomScreen::jclinit();
}

