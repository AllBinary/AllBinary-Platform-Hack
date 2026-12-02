// Generated Code Do Not Modify
namespace org\allbinary\midlet;

class MidletIcon extends \java\lang\Object_ {
    public static bool $jci_MidletIcon = false;
    public static dynamic $RESOURCE = 'icon';

    public static function jclinit(): void {
        if (self::$jci_MidletIcon) {
            return;
        }
        self::$jci_MidletIcon = true;
    }

    public function initFields_MidletIcon(): this {
        return $this;
    }

    public function jinit_MidletIcon_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MidletIcon();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MidletIcon(): void {
    \org\allbinary\midlet\MidletIcon::jclinit();
}

