// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class Anchor extends \java\lang\Object_ {
    public static bool $jci_Anchor = false;
    public static int $TOP_LEFT = 0;

    public static function jclinit(): void {
        if (self::$jci_Anchor) {
            return;
        }
        self::$jci_Anchor = true;
        self::$TOP_LEFT = (\javax\microedition\lcdui\Graphics::$TOP & \javax\microedition\lcdui\Graphics::$LEFT);
    }

    public function initFields_Anchor(): this {
        return $this;
    }

    public function jinit_Anchor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Anchor();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_Anchor(): void {
    \org\allbinary\graphics\Anchor::jclinit();
}

