// Generated Code Do Not Modify
namespace org\allbinary\gui\dialog;

class FileJDialog extends \javax\swing\JDialog {
    public dynamic $logUtil = null;
    public dynamic $finishedListenerInterface = null;
    public dynamic $jFileChooser1 = null;
    public static bool $jci_FileJDialog = false;

    public static function jclinit(): void {
        if (self::$jci_FileJDialog) {
            return;
        }
        self::$jci_FileJDialog = true;
    }

    public function initFields_FileJDialog(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_FileJDialog_0(): this {
        $this->jinit_JDialog_0();
        $this->initFields_FileJDialog();
        $this->initComponents_0();
        $this->getJFileChooser1_0()->setMultiSelectionEnabled_1(true);
        return $this;
    }
    public function jinit_FileJDialog_2(dynamic $parent, bool $modal): this {
        $this->jinit_JDialog_2($parent, $modal);
        $this->initFields_FileJDialog();
        $this->initComponents_0();
        $this->getJFileChooser1_0()->setMultiSelectionEnabled_1(true);
        return $this;
    }
    public function addFinishedListener_1(dynamic $finishedListenerInterface): void {
        $this->finishedListenerInterface = $finishedListenerInterface;
    }
    public function initComponents_0(): void {
        $this->jFileChooser1 = (new \javax\swing\JFileChooser())->jinit_JFileChooser_0();
        $this->setDefaultCloseOperation_1(\javax\swing\WindowConstants::$DISPOSE_ON_CLOSE);
        $this->jFileChooser1->addActionListener_1((new \org\allbinary\gui\dialog\FileJDialog_FileJDialog_Anon_initComponents_1())->jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1($this));
        $layout = (new \org\allbinary\gui\dialog\GroupLayout())->jinit_GroupLayout_1($this->getContentPane_0());
        $this->getContentPane_0()->setLayout_1($layout);
        $layout->setHorizontalGroup_1($layout->createParallelGroup_1(\org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->LEADING)->add_2(\org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->TRAILING, $layout->createSequentialGroup_0()->addContainerGap_2(\org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)->add_4($this->jFileChooser1, \org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, \org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE)->addContainerGap_0()));
        $layout->setVerticalGroup_1($layout->createParallelGroup_1(\org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->LEADING)->add_1($layout->createSequentialGroup_0()->addContainerGap_0()->add_4($this->jFileChooser1, \org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, 357, \org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE)->addContainerGap_2(\org\allbinary\gui\dialog\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)));
        $this->pack_0();
    }
    public function jFileChooser1ActionPerformed_1(dynamic $evt): void {
        $this->logUtil->putF_3(('Starting Action Command: ' . \JR::str($evt->getActionCommand_0())), $this, 'ActionPerformed');
        $files = $this->getJFileChooser1_0()->getSelectedFiles_0();
        if ((\JR::same($evt->getActionCommand_0(), $this->getJFileChooser1_0()->CANCEL_SELECTION))) {
            $this->setVisible_1(false);
        }
        if ((\JR::same($evt->getActionCommand_0(), $this->getJFileChooser1_0()->APPROVE_SELECTION))) {
            if ((($files !== null) && (\JR::alen($files) > 0))) {
                $this->finishedListenerInterface->onFiles_1($files);
            }
        }
    }
    public static function main_1(dynamic $args): void {
        \java\awt\EventQueue::invokeLater_1((new \org\allbinary\gui\dialog\FileJDialog_FileJDialog_Anon_main_1())->jinit_FileJDialog_FileJDialog_Anon_main_1_0());
    }
    public function getJFileChooser1_0(): dynamic {
        return $this->jFileChooser1;
    }
    public function setJFileChooser1_1(dynamic $jFileChooser1): void {
        $this->jFileChooser1 = $jFileChooser1;
    }
}

class FileJDialog_FileJDialog_Anon_initComponents_1 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_FileJDialog_FileJDialog_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_FileJDialog_FileJDialog_Anon_initComponents_1) {
            return;
        }
        self::$jci_FileJDialog_FileJDialog_Anon_initComponents_1 = true;
    }

    public function initFields_FileJDialog_FileJDialog_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_FileJDialog_FileJDialog_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->jFileChooser1ActionPerformed_1($evt);
        }
}

class FileJDialog_FileJDialog_Anon_main_1 extends \org\allbinary\thread\ARunnable {
    public static bool $jci_FileJDialog_FileJDialog_Anon_main_1 = false;

    public static function jclinit(): void {
        if (self::$jci_FileJDialog_FileJDialog_Anon_main_1) {
            return;
        }
        self::$jci_FileJDialog_FileJDialog_Anon_main_1 = true;
    }

    public function initFields_FileJDialog_FileJDialog_Anon_main_1(): this {
        return $this;
    }
        public function jinit_FileJDialog_FileJDialog_Anon_main_1_0(): this {
            $this->jinit_ARunnable_0();
            $this->initFields_FileJDialog_FileJDialog_Anon_main_1();
            return $this;
        }
        public function run_0(): void {
            (new \org\allbinary\gui\dialog\FileJDialog())->jinit_FileJDialog_2((new \javax\swing\JFrame())->jinit_JFrame_0(), true)->setVisible_1(true);
        }
}

<<__DynamicallyCallable>>
function jclinit_FileJDialog(): void {
    \org\allbinary\gui\dialog\FileJDialog::jclinit();
    \org\allbinary\gui\dialog\FileJDialog_FileJDialog_Anon_initComponents_1::jclinit();
    \org\allbinary\gui\dialog\FileJDialog_FileJDialog_Anon_main_1::jclinit();
}

