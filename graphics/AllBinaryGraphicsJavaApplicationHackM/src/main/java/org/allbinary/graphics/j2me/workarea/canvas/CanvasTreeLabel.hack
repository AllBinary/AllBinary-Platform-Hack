// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\canvas;

class CanvasTreeLabel extends \java\lang\Object_ {
    public dynamic $label = null;
    public static bool $jci_CanvasTreeLabel = false;

    public static function jclinit(): void {
        if (self::$jci_CanvasTreeLabel) {
            return;
        }
        self::$jci_CanvasTreeLabel = true;
    }

    public function initFields_CanvasTreeLabel(): this {
        return $this;
    }
    public function jinit_CanvasTreeLabel_1(dynamic $str): this {
        $this->jinit_Object_0();
        $this->initFields_CanvasTreeLabel();
        $this->label = $str;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->label;
    }
}

<<__DynamicallyCallable>>
function jclinit_CanvasTreeLabel(): void {
    \org\allbinary\graphics\j2me\workarea\canvas\CanvasTreeLabel::jclinit();
}

