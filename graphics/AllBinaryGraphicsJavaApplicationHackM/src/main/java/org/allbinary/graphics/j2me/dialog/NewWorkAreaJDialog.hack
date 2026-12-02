// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\dialog;

class NewWorkAreaJDialog extends \javax\swing\JDialog {
    public dynamic $parent = null;
    public dynamic $dimension = null;
    public dynamic $xSizeJTextField = null;
    public dynamic $ySizeJTextField = null;
    public dynamic $nameJTextField = null;
    public static bool $jci_NewWorkAreaJDialog = false;

    public static function jclinit(): void {
        if (self::$jci_NewWorkAreaJDialog) {
            return;
        }
        self::$jci_NewWorkAreaJDialog = true;
    }

    public function initFields_NewWorkAreaJDialog(): this {
        return $this;
    }
    public function jinit_NewWorkAreaJDialog_4(dynamic $parent, bool $modal, dynamic $dimension, dynamic $newName): this {
        $this->jinit_JDialog_2($parent, $modal);
        $this->initFields_NewWorkAreaJDialog();
        try {
            $this->initComponents_0();
            $this->parent = $parent;
            $this->xSizeJTextField = (new \org\allbinary\graphics\j2me\dialog\JTextField())->jinit_JTextField_1('12');
            $this->ySizeJTextField = (new \org\allbinary\graphics\j2me\dialog\JTextField())->jinit_JTextField_1('12');
            $this->nameJTextField = (new \org\allbinary\graphics\j2me\dialog\JTextField())->jinit_JTextField_1($newName);
            $this->dimension = $dimension;
            $submitButton = (new \org\allbinary\graphics\j2me\dialog\JButton())->jinit_JButton_1('Ok');
            $submitButton->addActionListener_1((new \org\allbinary\graphics\j2me\dialog\NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1())->jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1($this));
            $this->setSize_2(150, 100);
            $this->getContentPane_0()->setLayout_1((new \org\allbinary\graphics\j2me\dialog\GridLayout())->jinit_GridLayout_2(5, 2));
            $this->getContentPane_0()->add_1((new \org\allbinary\graphics\j2me\dialog\JLabel())->jinit_JLabel_1('Please enter'));
            $this->getContentPane_0()->add_1((new \org\allbinary\graphics\j2me\dialog\JLabel())->jinit_JLabel_1(' the size.'));
            $this->getContentPane_0()->add_1((new \org\allbinary\graphics\j2me\dialog\JLabel())->jinit_JLabel_1('Name:'));
            $this->getContentPane_0()->add_1($this->nameJTextField);
            $this->getContentPane_0()->add_1((new \org\allbinary\graphics\j2me\dialog\JLabel())->jinit_JLabel_1('X: '));
            $this->getContentPane_0()->add_1($this->xSizeJTextField);
            $this->getContentPane_0()->add_1((new \org\allbinary\graphics\j2me\dialog\JLabel())->jinit_JLabel_1('Y: '));
            $this->getContentPane_0()->add_1($this->ySizeJTextField);
            $this->getContentPane_0()->add_1($submitButton);
            $this->show_0();
        } catch (\Throwable $jxN77235) {
            $jcN77235 = \JR::caught($jxN77235);
            if (($jcN77235 is \java\lang\Exception)) {
                $e = $jcN77235;
            throw \JR::t($e);
            } else {
                throw $jxN77235;
            }
        }
        return $this;
    }
    public function disposeNewDialog_0(): void {
        try {
            $canvasWidth = \JR::box('Integer', $this->xSizeJTextField->getText_0());
            $canvasHeight = \JR::box('Integer', $this->ySizeJTextField->getText_0());
            $newName = $this->nameJTextField->getText_0();
            if (($newName === null)) {
                throw \JR::t((new \org\allbinary\graphics\j2me\GraphicsException())->jinit_GraphicsException_3('No Name', $this, 'disposeNewDialog'));
            }
            $workAreaJPanel = (new \org\allbinary\graphics\j2me\workarea\WorkAreaJPanel())->jinit_WorkAreaJPanel_4($newName, $this->dimension, \JN::intValue_0($canvasWidth), \JN::intValue_0($canvasHeight));
            $workAreaJPanel->setLayout_1((new \org\allbinary\graphics\j2me\dialog\GridLayout())->jinit_GridLayout_2(1, 1));
            $this->parent->add_1($workAreaJPanel);
            $this->dispose_0();
        } catch (\Throwable $jxN78126) {
            $jcN78126 = \JR::caught($jxN78126);
            if (($jcN78126 is \java\lang\Exception)) {
                $e = $jcN78126;
            throw \JR::t($e);
            } else {
                throw $jxN78126;
            }
        }
    }
    public function initComponents_0(): void {
        $this->addWindowListener_1((new \org\allbinary\graphics\j2me\dialog\NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1())->jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1($this));
        $this->pack_0();
    }
    public function closeDialog_1(dynamic $evt): void {
        $this->setVisible_1(false);
        $this->dispose_0();
    }
    public static function main_1(dynamic $args): void {
        try {
            (new \org\allbinary\graphics\j2me\dialog\NewWorkAreaJDialog())->jinit_NewWorkAreaJDialog_4((new \org\allbinary\graphics\j2me\MyFrame())->jinit_MyFrame_0(), true, (new \org\allbinary\graphics\j2me\dialog\Dimension())->jinit_Dimension_2(100, 100), 'testing')->show_0();
        } catch (\Throwable $jxN78798) {
            $jcN78798 = \JR::caught($jxN78798);
            if (($jcN78798 is \java\lang\Exception)) {
                $e = $jcN78798;
            } else {
                throw $jxN78798;
            }
        }
    }
}

class NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 = false;

    public static function jclinit(): void {
        if (self::$jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1) {
            return;
        }
        self::$jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 = true;
    }

    public function initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1(): this {
        return $this;
    }
        public function jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            try {
                $this->jouter->disposeNewDialog_0();
            } catch (\Throwable $jxN79058) {
                $jcN79058 = \JR::caught($jxN79058);
                if (($jcN79058 is \java\lang\Exception)) {
                    $e = $jcN79058;
                } else {
                    throw $jxN79058;
                }
            }
        }
}

class NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 extends \java\awt\event\WindowAdapter {
    public dynamic $jouter = null;
    public static bool $jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1) {
            return;
        }
        self::$jci_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 = true;
    }

    public function initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_WindowAdapter_0();
            $this->initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function windowClosing_1(dynamic $evt): void {
            $this->jouter->closeDialog_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_NewWorkAreaJDialog(): void {
    \org\allbinary\graphics\j2me\dialog\NewWorkAreaJDialog::jclinit();
    \org\allbinary\graphics\j2me\dialog\NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1::jclinit();
    \org\allbinary\graphics\j2me\dialog\NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1::jclinit();
}

