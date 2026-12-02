// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\color;

class ColorChooser extends \javax\swing\JPanel {
    public dynamic $jColorChooser1 = null;
    public static bool $jci_ColorChooser = false;

    public static function jclinit(): void {
        if (self::$jci_ColorChooser) {
            return;
        }
        self::$jci_ColorChooser = true;
    }

    public function initFields_ColorChooser(): this {
        return $this;
    }
    public function jinit_ColorChooser_0(): this {
        $this->jinit_JPanel_0();
        $this->initFields_ColorChooser();
        $this->initComponents_0();
        return $this;
    }
    public function initComponents_0(): void {
        $this->jColorChooser1 = (new \javax\swing\JColorChooser())->jinit_JColorChooser_0();
        $this->setLayout_1((new \java\awt\BorderLayout())->jinit_BorderLayout_0());
        $this->add_2($this->jColorChooser1, \java\awt\BorderLayout::$CENTER);
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorChooser(): void {
    \org\allbinary\graphics\j2me\workarea\color\ColorChooser::jclinit();
}

