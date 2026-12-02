// Generated Code Do Not Modify
namespace org\allbinary\image\gui;

class ResizeImageJPanel extends \javax\swing\JPanel implements \org\allbinary\media\image\ImageProcessorInputCompositeInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $imageProcessorInput = null;
    public dynamic $aboveJButton = null;
    public dynamic $adjustFor16AboveJButton = null;
    public dynamic $adjustFor16BelowJButton = null;
    public dynamic $floatPercentJTextField = null;
    public dynamic $jComboBox1 = null;
    public dynamic $jLabel1 = null;
    public dynamic $jLabel2 = null;
    public dynamic $jLabel3 = null;
    public dynamic $jTextField1 = null;
    public dynamic $jTextField2 = null;
    public dynamic $updateJButton = null;
    public static bool $jci_ResizeImageJPanel = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel) {
            return;
        }
        self::$jci_ResizeImageJPanel = true;
    }

    public function initFields_ResizeImageJPanel(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_ResizeImageJPanel_1(dynamic $imageProcessorInput): this {
        $this->jinit_JPanel_0();
        $this->initFields_ResizeImageJPanel();
        $this->initComponents_0();
        $this->imageProcessorInput = $imageProcessorInput;
        $numberStringArray = \JR::newArray(101, null);
        $numberStringArray->a[0] = \java\lang\Integer::toString_1(-1);
        $index = 1;
        for (; ($index < 100); $index = \JR::i32($index + 1)) {
            $numberStringArray->a[$index] = \java\lang\Integer::toString_1($index);
        }
        $this->jComboBox1->setModel_1((new \javax\swing\DefaultComboBoxModel())->jinit_DefaultComboBoxModel_1($numberStringArray));
        $araster = $this->imageProcessorInput->getBufferedImageArray_0()->a[0]->getAlphaRaster_0();
        if (($araster === null)) {
            \java\lang\System::$out->println_1('there is no Alpha channel!!!!!!!!!');
        } else {
            \java\lang\System::$out->println_1('Alpha channel found !');
        }
        return $this;
    }
    public function process_0(): void {
        (new \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_process_1())->jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1_1($this)->start_0();
    }
    public function update_0(): void {
        (new \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_update_1())->jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1_1($this)->start_0();
    }
    public function updateFor16Above_0(): void {
        (new \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1())->jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1_1($this)->start_0();
    }
    public function updateFor16Below_0(): void {
        (new \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1())->jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1_1($this)->start_0();
    }
    public function getImageProcessorInput_0(): dynamic {
        return $this->imageProcessorInput;
    }
    public function setImageProcessorInput_1(dynamic $imageProcessorInput): void {
        $this->imageProcessorInput = $imageProcessorInput;
    }
    public function initComponents_0(): void {
        $this->jLabel1 = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->jComboBox1 = (new \javax\swing\JComboBox())->jinit_JComboBox_0();
        $this->aboveJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jTextField1 = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->jLabel2 = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->jLabel3 = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->jTextField2 = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->updateJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->floatPercentJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->adjustFor16AboveJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->adjustFor16BelowJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jLabel1->setText_1('Percent:');
        $this->jComboBox1->setModel_1((new \javax\swing\DefaultComboBoxModel())->jinit_DefaultComboBoxModel_1(\JR::arr(vec['Item 1', 'Item 2', 'Item 3', 'Item 4'])));
        $this->aboveJButton->setText_1('Process');
        $this->aboveJButton->addActionListener_1((new \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1())->jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1_1($this));
        $this->jLabel2->setText_1('Width:');
        $this->jLabel3->setText_1('Height:');
        $this->updateJButton->setText_1('Update');
        $this->updateJButton->addActionListener_1((new \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2())->jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2_1($this));
        $this->floatPercentJTextField->setText_1('-1.000000');
        $this->floatPercentJTextField->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(120, 22));
        $this->adjustFor16AboveJButton->setText_1('Adjust for 16 Above');
        $this->adjustFor16AboveJButton->addActionListener_1((new \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3())->jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3_1($this));
        $this->adjustFor16BelowJButton->setText_1('Adjust for 16 Below');
        $this->adjustFor16BelowJButton->addActionListener_1((new \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4())->jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4_1($this));
        $layout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this);
        $this->setLayout_1($layout);
        $layout->setHorizontalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($layout->createSequentialGroup_0()->addContainerGap_0()->addGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_1($this->jLabel1)->addComponent_1($this->jLabel2)->addComponent_1($this->jLabel3))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($layout->createParallelGroup_2(\javax\swing\GroupLayout::$Alignment->LEADING, false)->addComponent_4($this->jComboBox1, 0, \javax\swing\GroupLayout::$DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)->addComponent_1($this->jTextField1)->addComponent_1($this->jTextField2))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->UNRELATED)->addGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_4($this->floatPercentJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addComponent_1($this->adjustFor16AboveJButton)->addComponent_1($this->adjustFor16BelowJButton))->addContainerGap_2(\javax\swing\GroupLayout::$DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE))->addGroup_1($layout->createSequentialGroup_0()->addComponent_1($this->updateJButton)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_1($this->aboveJButton)->addGap_3(0, 250, \java\lang\Short::$MAX_VALUE)));
        $layout->setVerticalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($layout->createSequentialGroup_0()->addContainerGap_0()->addGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->jLabel1)->addComponent_4($this->jComboBox1, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addComponent_4($this->floatPercentJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_4($this->jTextField1, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addComponent_1($this->jLabel2)->addComponent_1($this->adjustFor16AboveJButton))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->jLabel3)->addComponent_4($this->jTextField2, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addComponent_1($this->adjustFor16BelowJButton))->addGap_3(18, 18, 18)->addGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->aboveJButton)->addComponent_1($this->updateJButton))->addContainerGap_2(175, \java\lang\Short::$MAX_VALUE)));
    }
    public function aboveJButtonActionPerformed_1(dynamic $evt): void {
        $this->process_0();
    }
    public function updateJButtonActionPerformed_1(dynamic $evt): void {
        $this->update_0();
    }
    public function adjustFor16AboveJButtonActionPerformed_1(dynamic $evt): void {
        $this->updateFor16Above_0();
    }
    public function adjustFor16BelowJButtonActionPerformed_1(dynamic $evt): void {
        $this->updateFor16Below_0();
    }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 extends \java\lang\Thread {
    public dynamic $jouter = null;
    public static bool $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1) {
            return;
        }
        self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 = true;
    }

    public function initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1(): this {
        return $this;
    }
        public function jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1_1(dynamic $jouter): this {
            $this->jinit_Thread_0();
            $this->initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            try {
                $imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
                $percent = \java\lang\Integer::valueOf_1($this->jouter->jComboBox1->getSelectedItem_0());
                $percentAsFloat = \java\lang\Float_::parseFloat_1($this->jouter->floatPercentJTextField->getText_0());
                $imageProcessorInput = $this->jouter->getImageProcessorInput_0();
                $files = $imageProcessorInput->getFiles_0();
                $generatedBufferedImageArray = \JR::nul();
                if ((\JN::intValue_0($percentAsFloat) != -1)) {
                    $generatedBufferedImageArray = $imageUtil->createBufferedImage2_3($imageProcessorInput->getBufferedImageArray_0(), $percentAsFloat, true);
                } else if ((\JN::intValue_0($percent) != -1)) {
                    $generatedBufferedImageArray = $imageUtil->createBufferedImageForResize_3($imageProcessorInput->getBufferedImageArray_0(), $percent, true);
                } else {
                    $width = \java\lang\Integer::valueOf_1($this->jouter->jTextField1->getText_0());
                    $height = \java\lang\Integer::valueOf_1($this->jouter->jTextField2->getText_0());
                    $generatedBufferedImageArray = $imageUtil->createBufferedImage3_4($imageProcessorInput->getBufferedImageArray_0(), $width, $height, true);
                }
                $araster = $generatedBufferedImageArray->a[0]->getAlphaRaster_0();
                if (($araster === null)) {
                    \java\lang\System::$out->println_1('No Alpha Channel In Result');
                } else {
                    \java\lang\System::$out->println_1('Found Alpha Channel In Result');
                }
                $imagePersistanceUtil = \org\allbinary\media\image\ImagePersistanceUtil::getInstance_0();
                $index = 0;
                for (; ($index < \JR::alen($generatedBufferedImageArray)); $index = \JR::i32($index + 1)) {
                    $imagePersistanceUtil->saveWithBatik_2(\org\allbinary\logic\io\file\FileWrapperUtil::wrapFile_1($files->a[$index]), $generatedBufferedImageArray->a[$index]);
                }
                \JS::repaint_0($this->jouter->getParent_0());
            } catch (\Throwable $jxN76935) {
                $jcN76935 = \JR::caught($jxN76935);
                if (($jcN76935 is \java\lang\Exception)) {
                    $e = $jcN76935;
                $logUtil->put_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->commonStrings->RUN, $e);
                } else {
                    throw $jxN76935;
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 extends \java\lang\Thread {
    public dynamic $jouter = null;
    public static bool $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1) {
            return;
        }
        self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 = true;
    }

    public function initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1(): this {
        return $this;
    }
        public function jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1_1(dynamic $jouter): this {
            $this->jinit_Thread_0();
            $this->initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            try {
                $imageProcessorInput = $this->jouter->getImageProcessorInput_0();
                $size = \JR::alen($imageProcessorInput->getBufferedImageArray_0());
                $bufferedImageArray = $imageProcessorInput->getBufferedImageArray_0();
                $bufferedImage = \JR::nul();
                $index = 0;
                for (; ($index < $size); $index = \JR::i32($index + 1)) {
                    $bufferedImage = $bufferedImageArray->a[0];
                    $this->jouter->jTextField1->setText_1(\java\lang\Integer::toString_1($bufferedImage->getWidth_0()));
                    $this->jouter->jTextField2->setText_1(\java\lang\Integer::toString_1($bufferedImage->getHeight_0()));
                }
                \JS::repaint_0($this->jouter->getParent_0());
            } catch (\Throwable $jxN78463) {
                $jcN78463 = \JR::caught($jxN78463);
                if (($jcN78463 is \java\lang\Exception)) {
                    $e = $jcN78463;
                $logUtil->put_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->commonStrings->RUN, $e);
                } else {
                    throw $jxN78463;
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 extends \java\lang\Thread {
    public dynamic $jouter = null;
    public static bool $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1) {
            return;
        }
        self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 = true;
    }

    public function initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1(): this {
        return $this;
    }
        public function jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1_1(dynamic $jouter): this {
            $this->jinit_Thread_0();
            $this->initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            try {
                $imageProcessorInput = $this->jouter->getImageProcessorInput_0();
                $size = \JR::alen($imageProcessorInput->getBufferedImageArray_0());
                $bufferedImageArray = $imageProcessorInput->getBufferedImageArray_0();
                $bufferedImage = \JR::nul();
                $index = 0;
                for (; ($index < $size); $index = \JR::i32($index + 1)) {
                    $bufferedImage = $bufferedImageArray->a[0];
                    $this->jouter->jTextField1->setText_1(\java\lang\Integer::toString_1(\JR::i32(\JR::idiv($bufferedImage->getWidth_0(), 16) * 16)));
                    $this->jouter->jTextField2->setText_1(\java\lang\Integer::toString_1(\JR::i32(\JR::idiv($bufferedImage->getHeight_0(), 16) * 16)));
                }
                \JS::repaint_0($this->jouter->getParent_0());
            } catch (\Throwable $jxN79221) {
                $jcN79221 = \JR::caught($jxN79221);
                if (($jcN79221 is \java\lang\Exception)) {
                    $e = $jcN79221;
                $logUtil->put_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->commonStrings->RUN, $e);
                } else {
                    throw $jxN79221;
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 extends \java\lang\Thread {
    public dynamic $jouter = null;
    public static bool $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1) {
            return;
        }
        self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 = true;
    }

    public function initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1(): this {
        return $this;
    }
        public function jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1_1(dynamic $jouter): this {
            $this->jinit_Thread_0();
            $this->initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            try {
                $imageProcessorInput = $this->jouter->getImageProcessorInput_0();
                $size = \JR::alen($imageProcessorInput->getBufferedImageArray_0());
                $bufferedImageArray = $imageProcessorInput->getBufferedImageArray_0();
                $bufferedImage = \JR::nul();
                $index = 0;
                for (; ($index < $size); $index = \JR::i32($index + 1)) {
                    $bufferedImage = $bufferedImageArray->a[0];
                    $this->jouter->jTextField1->setText_1(\java\lang\Integer::toString_1(\JR::i32((\JR::i32((\JR::idiv($bufferedImage->getWidth_0(), 16)) + 1)) * 16)));
                    $this->jouter->jTextField2->setText_1(\java\lang\Integer::toString_1(\JR::i32((\JR::i32((\JR::idiv($bufferedImage->getHeight_0(), 16)) + 1)) * 16)));
                }
                \JS::repaint_0($this->jouter->getParent_0());
            } catch (\Throwable $jxN80015) {
                $jcN80015 = \JR::caught($jxN80015);
                if (($jcN80015 is \java\lang\Exception)) {
                    $e = $jcN80015;
                $logUtil->put_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->commonStrings->RUN, $e);
                } else {
                    throw $jxN80015;
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1) {
            return;
        }
        self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 = true;
    }

    public function initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->aboveJButtonActionPerformed_1($evt);
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2) {
            return;
        }
        self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 = true;
    }

    public function initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2(): this {
        return $this;
    }
        public function jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->updateJButtonActionPerformed_1($evt);
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3) {
            return;
        }
        self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 = true;
    }

    public function initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3(): this {
        return $this;
    }
        public function jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->adjustFor16AboveJButtonActionPerformed_1($evt);
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 = false;

    public static function jclinit(): void {
        if (self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4) {
            return;
        }
        self::$jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 = true;
    }

    public function initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4(): this {
        return $this;
    }
        public function jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->adjustFor16BelowJButtonActionPerformed_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_ResizeImageJPanel(): void {
    \org\allbinary\image\gui\ResizeImageJPanel::jclinit();
    \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_process_1::jclinit();
    \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_update_1::jclinit();
    \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1::jclinit();
    \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1::jclinit();
    \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1::jclinit();
    \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2::jclinit();
    \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3::jclinit();
    \org\allbinary\image\gui\ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4::jclinit();
}

