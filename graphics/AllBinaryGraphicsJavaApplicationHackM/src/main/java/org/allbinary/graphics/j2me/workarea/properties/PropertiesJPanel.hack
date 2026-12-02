// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\properties;

class PropertiesJPanel extends \javax\swing\JPanel {
    public dynamic $rotateJButton = null;
    public dynamic $copyVerticalJButton = null;
    public dynamic $leftJButton = null;
    public dynamic $rotateJPanel = null;
    public dynamic $angleJTextField = null;
    public dynamic $workAreaPropertiesJPanel = null;
    public dynamic $modifierJPanel = null;
    public dynamic $upJButton = null;
    public dynamic $jPanel8 = null;
    public dynamic $downJButton = null;
    public dynamic $jPanel7 = null;
    public dynamic $rightJButton = null;
    public dynamic $copyHorizontalJButton = null;
    public static bool $jci_PropertiesJPanel = false;

    public static function jclinit(): void {
        if (self::$jci_PropertiesJPanel) {
            return;
        }
        self::$jci_PropertiesJPanel = true;
    }

    public function initFields_PropertiesJPanel(): this {
        return $this;
    }
    public function jinit_PropertiesJPanel_0(): this {
        $this->jinit_JPanel_0();
        $this->initFields_PropertiesJPanel();
        $this->initComponents_0();
        return $this;
    }
    public function set_1(dynamic $panel): void {
        $this->workAreaPropertiesJPanel->add_1($panel);
        $this->repaint_0();
    }
    public function initComponents_0(): void {
        $this->workAreaPropertiesJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->modifierJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->copyVerticalJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->copyHorizontalJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->rotateJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->rotateJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->angleJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->jPanel7 = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->upJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->downJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jPanel8 = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->leftJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->rightJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(2, 1));
        $this->workAreaPropertiesJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_0());
        $this->add_1($this->workAreaPropertiesJPanel);
        $this->modifierJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(6, 0));
        $this->copyVerticalJButton->setFont_1((new \java\awt\Font())->jinit_Font_3('Dialog', 0, 10));
        $this->copyVerticalJButton->setText_1('Copy Vertical');
        $this->modifierJPanel->add_1($this->copyVerticalJButton);
        $this->copyHorizontalJButton->setFont_1((new \java\awt\Font())->jinit_Font_3('Dialog', 0, 10));
        $this->copyHorizontalJButton->setText_1('Copy Horizontal');
        $this->modifierJPanel->add_1($this->copyHorizontalJButton);
        $this->rotateJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 2));
        $this->rotateJButton->setFont_1((new \java\awt\Font())->jinit_Font_3('Dialog', 0, 10));
        $this->rotateJButton->setText_1('Rotate');
        $this->rotateJPanel->add_1($this->rotateJButton);
        $this->angleJTextField->setText_1('Angle');
        $this->rotateJPanel->add_1($this->angleJTextField);
        $this->modifierJPanel->add_1($this->rotateJPanel);
        $this->jPanel7->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 2));
        $this->upJButton->setFont_1((new \java\awt\Font())->jinit_Font_3('Dialog', 0, 10));
        $this->upJButton->setText_1('Up');
        $this->jPanel7->add_1($this->upJButton);
        $this->downJButton->setFont_1((new \java\awt\Font())->jinit_Font_3('Dialog', 0, 10));
        $this->downJButton->setText_1('Down');
        $this->jPanel7->add_1($this->downJButton);
        $this->modifierJPanel->add_1($this->jPanel7);
        $this->jPanel8->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 2));
        $this->leftJButton->setFont_1((new \java\awt\Font())->jinit_Font_3('Dialog', 0, 10));
        $this->leftJButton->setText_1('Left');
        $this->jPanel8->add_1($this->leftJButton);
        $this->rightJButton->setFont_1((new \java\awt\Font())->jinit_Font_3('Dialog', 0, 10));
        $this->rightJButton->setText_1('Right');
        $this->jPanel8->add_1($this->rightJButton);
        $this->modifierJPanel->add_1($this->jPanel8);
        $this->add_1($this->modifierJPanel);
    }
}

<<__DynamicallyCallable>>
function jclinit_PropertiesJPanel(): void {
    \org\allbinary\graphics\j2me\workarea\properties\PropertiesJPanel::jclinit();
}

