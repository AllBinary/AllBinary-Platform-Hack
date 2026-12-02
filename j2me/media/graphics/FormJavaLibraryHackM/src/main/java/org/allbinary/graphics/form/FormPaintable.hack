// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class FormPaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $form = null;
    public static bool $jci_FormPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_FormPaintable) {
            return;
        }
        self::$jci_FormPaintable = true;
    }

    public function initFields_FormPaintable(): this {
        return $this;
    }
    public function jinit_FormPaintable_1(dynamic $form): this {
        $this->jinit_Paintable_0();
        $this->initFields_FormPaintable();
        $this->form = $form;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->form->paint_1($graphics);
    }
    public function getForm_0(): dynamic {
        return $this->form;
    }
}

<<__DynamicallyCallable>>
function jclinit_FormPaintable(): void {
    \org\allbinary\graphics\form\FormPaintable::jclinit();
}

