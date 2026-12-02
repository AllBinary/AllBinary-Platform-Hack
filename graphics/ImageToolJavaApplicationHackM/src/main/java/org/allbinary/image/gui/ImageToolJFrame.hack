// Generated Code Do Not Modify
namespace org\allbinary\image\gui;

class ImageToolJFrame extends \javax\swing\JFrame implements \org\allbinary\gui\dialog\FileJDialogListenerInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $fileJDialog = null;
    public dynamic $imageProcessorInput = null;
    public dynamic $analysisActionJDialog = null;
    public dynamic $analyzeJMenuItem = null;
    public dynamic $blueJLabel = null;
    public dynamic $colorRangeJLabel = null;
    public dynamic $createStripImageJMenuItem = null;
    public dynamic $fileJMenu = null;
    public dynamic $generateSpriteSplitterMenuItem = null;
    public dynamic $generateRotationMenuItem = null;
    public dynamic $generateMirrorSpriteMenuItem = null;
    public dynamic $generateRotationSpriteJMenuItem = null;
    public dynamic $greenJLabel = null;
    public dynamic $jPanel1 = null;
    public dynamic $mainJMenuBar = null;
    public dynamic $maxBlueJTextField = null;
    public dynamic $maxGreenJTextField = null;
    public dynamic $maxJLabel = null;
    public dynamic $maxRedJTextField = null;
    public dynamic $minBlueJTextField = null;
    public dynamic $minGreenJTextField = null;
    public dynamic $minJLabel = null;
    public dynamic $minRedJTextField = null;
    public dynamic $mirrorJMenuItem = null;
    public dynamic $okJButton = null;
    public dynamic $openImageJMenuItem = null;
    public dynamic $processingJMenu = null;
    public dynamic $redJLabel = null;
    public dynamic $scaleImagesJMenuItem = null;
    public dynamic $canvasImagesJMenuItem = null;
    public dynamic $createIconImagesJMenuItem = null;
    public dynamic $titleJLabel = null;
    public static bool $jci_ImageToolJFrame = false;
    public static dynamic $imageProcessorInputCompositeInterface = null;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame) {
            return;
        }
        self::$jci_ImageToolJFrame = true;
    }

    public function initFields_ImageToolJFrame(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_ImageToolJFrame_0(): this {
        $this->jinit_JFrame_0();
        $this->initFields_ImageToolJFrame();
        $this->initComponents_0();
        $commonPhoneStrings = \org\allbinary\string\CommonPhoneStrings::getInstance_0();
        $this->setSize_2(640, 480);
        $this->getMaxRedJTextField_0()->setText_1('255');
        $this->getMaxGreenJTextField_0()->setText_1('255');
        $this->getMaxBlueJTextField_0()->setText_1('255');
        $this->getMinRedJTextField_0()->setText_1($commonPhoneStrings->ZERO);
        $this->getMinGreenJTextField_0()->setText_1($commonPhoneStrings->ZERO);
        $this->getMinBlueJTextField_0()->setText_1($commonPhoneStrings->ZERO);
        $this->fileJDialog = (new \org\allbinary\gui\dialog\FileJDialog())->jinit_FileJDialog_0();
        $this->fileJDialog->addFinishedListener_1($this);
        return $this;
    }
    public function initComponents_0(): void {
        $this->analysisActionJDialog = (new \javax\swing\JDialog())->jinit_JDialog_0();
        $this->titleJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->colorRangeJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->redJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->minJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->maxJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->greenJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->blueJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->minRedJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->maxRedJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->maxGreenJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->minBlueJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->maxBlueJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->okJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->minGreenJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->jPanel1 = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->mainJMenuBar = (new \javax\swing\JMenuBar())->jinit_JMenuBar_0();
        $this->fileJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->openImageJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->processingJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->analyzeJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->generateSpriteSplitterMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->generateRotationMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->generateMirrorSpriteMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->generateRotationSpriteJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->createStripImageJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->mirrorJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->scaleImagesJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->canvasImagesJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->createIconImagesJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->analysisActionJDialog->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(350, 250));
        $this->titleJLabel->setText_1('              Color At Action Options            ');
        $this->colorRangeJLabel->setText_1('Color Range');
        $this->redJLabel->setText_1('Red:');
        $this->minJLabel->setText_1('Minimum');
        $this->maxJLabel->setText_1('Maximum');
        $this->greenJLabel->setText_1('Green:');
        $this->blueJLabel->setText_1('Blue:');
        $this->okJButton->setText_1('OK');
        $this->okJButton->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1($this));
        $analysisActionJDialogLayout = (new \org\allbinary\image\gui\GroupLayout())->jinit_GroupLayout_1($this->analysisActionJDialog->getContentPane_0());
        $this->analysisActionJDialog->getContentPane_0()->setLayout_1($analysisActionJDialogLayout);
        $analysisActionJDialogLayout->setHorizontalGroup_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING)->add_1($analysisActionJDialogLayout->createSequentialGroup_0()->addContainerGap_0()->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING)->add_1($analysisActionJDialogLayout->createSequentialGroup_0()->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING)->add_1($this->blueJLabel)->add_1($this->greenJLabel)->add_1($this->redJLabel)->add_1($this->colorRangeJLabel))->add_3(29, 29, 29)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING)->add_5(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->TRAILING, $this->minJLabel, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, 58, \java\lang\Short::$MAX_VALUE)->add_1($analysisActionJDialogLayout->createParallelGroup_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->TRAILING, false)->add_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING, $this->minBlueJTextField)->add_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING, $this->minGreenJTextField)->add_5(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING, $this->minRedJTextField, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, 42, \java\lang\Short::$MAX_VALUE)->add_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING, $this->okJButton)))->addPreferredGap_1(\org\allbinary\image\gui\org::$jdesktop->layout->LayoutStyle->RELATED)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->TRAILING)->add_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING, $analysisActionJDialogLayout->createSequentialGroup_0()->add_1($analysisActionJDialogLayout->createParallelGroup_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->TRAILING, false)->add_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING, $this->maxRedJTextField)->add_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING, $analysisActionJDialogLayout->createSequentialGroup_0()->add_3(1, 1, 1)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING)->add_1($this->maxBlueJTextField)->add_4($this->maxGreenJTextField, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, 43, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE))))->addPreferredGap_3(\org\allbinary\image\gui\org::$jdesktop->layout->LayoutStyle->RELATED, 17, \java\lang\Short::$MAX_VALUE))->add_5(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING, $this->maxJLabel, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, 61, \java\lang\Short::$MAX_VALUE))->addContainerGap_0())->add_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->TRAILING, $analysisActionJDialogLayout->createSequentialGroup_0()->add_1($this->titleJLabel)->add_3(25, 25, 25)))));
        $analysisActionJDialogLayout->setVerticalGroup_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->LEADING)->add_1($analysisActionJDialogLayout->createSequentialGroup_0()->add_1($this->titleJLabel)->addPreferredGap_1(\org\allbinary\image\gui\org::$jdesktop->layout->LayoutStyle->RELATED)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->BASELINE)->add_1($this->minJLabel)->add_1($this->colorRangeJLabel)->add_1($this->maxJLabel))->addPreferredGap_1(\org\allbinary\image\gui\org::$jdesktop->layout->LayoutStyle->RELATED)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->TRAILING)->add_1($this->redJLabel)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->BASELINE)->add_4($this->minRedJTextField, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE)->add_4($this->maxRedJTextField, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE)))->addPreferredGap_1(\org\allbinary\image\gui\org::$jdesktop->layout->LayoutStyle->RELATED)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->TRAILING)->add_1($this->greenJLabel)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->BASELINE)->add_4($this->minGreenJTextField, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE)->add_4($this->maxGreenJTextField, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE)))->addPreferredGap_1(\org\allbinary\image\gui\org::$jdesktop->layout->LayoutStyle->RELATED)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->TRAILING)->add_1($this->blueJLabel)->add_1($analysisActionJDialogLayout->createParallelGroup_1(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->BASELINE)->add_4($this->minBlueJTextField, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE)->add_4($this->maxBlueJTextField, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->PREFERRED_SIZE)))->add_3(16, 16, 16)->add_1($this->okJButton)->addContainerGap_2(\org\allbinary\image\gui\org::$jdesktop->layout->GroupLayout->DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)));
        $this->setDefaultCloseOperation_1(\javax\swing\WindowConstants::$EXIT_ON_CLOSE);
        $this->getContentPane_0()->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        $this->jPanel1->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        $this->getContentPane_0()->add_1($this->jPanel1);
        $this->fileJMenu->setText_1('File');
        $this->fileJMenu->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1($this));
        $this->openImageJMenuItem->setText_1('Open');
        $this->openImageJMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1($this));
        $this->fileJMenu->add_1($this->openImageJMenuItem);
        $this->mainJMenuBar->add_1($this->fileJMenu);
        $this->processingJMenu->setText_1('Processing');
        $this->processingJMenu->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1($this));
        $this->analyzeJMenuItem->setText_1('Image Analyze');
        $this->analyzeJMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1($this));
        $this->processingJMenu->add_1($this->analyzeJMenuItem);
        $this->generateMirrorSpriteMenuItem->setText_1('Mirror Sprite Generator');
        $this->generateMirrorSpriteMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1($this));
        $this->processingJMenu->add_1($this->generateMirrorSpriteMenuItem);
        $this->generateRotationSpriteJMenuItem->setText_1('Rotation Sprite Generator');
        $this->generateRotationSpriteJMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1($this));
        $this->processingJMenu->add_1($this->generateRotationSpriteJMenuItem);
        $this->generateSpriteSplitterMenuItem->setText_1('Sprite Splitter Generator');
        $this->generateSpriteSplitterMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1($this));
        $this->processingJMenu->add_1($this->generateSpriteSplitterMenuItem);
        $this->generateRotationMenuItem->setText_1('Rotate Image Generator');
        $this->generateRotationMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1($this));
        $this->processingJMenu->add_1($this->generateRotationMenuItem);
        $this->createStripImageJMenuItem->setText_1('Multi Image Unifier');
        $this->createStripImageJMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1($this));
        $this->processingJMenu->add_1($this->createStripImageJMenuItem);
        $this->mirrorJMenuItem->setText_1('Mirror Image(s)');
        $this->mirrorJMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1($this));
        $this->processingJMenu->add_1($this->mirrorJMenuItem);
        $this->scaleImagesJMenuItem->setText_1('Scale Image(s)');
        $this->scaleImagesJMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1($this));
        $this->processingJMenu->add_1($this->scaleImagesJMenuItem);
        $this->canvasImagesJMenuItem->setText_1('Canvas Image(s)');
        $this->canvasImagesJMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1($this));
        $this->processingJMenu->add_1($this->canvasImagesJMenuItem);
        $this->createIconImagesJMenuItem->setText_1('Create Icon Image(s)');
        $this->createIconImagesJMenuItem->addActionListener_1((new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1($this));
        $this->processingJMenu->add_1($this->createIconImagesJMenuItem);
        $this->mainJMenuBar->add_1($this->processingJMenu);
        $this->setJMenuBar_1($this->mainJMenuBar);
        $this->pack_0();
    }
    public function createStripImageJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $imageUnifierJPanel = (new \org\allbinary\image\gui\ImageUnifierJPanel())->jinit_ImageUnifierJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($imageUnifierJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $imageUnifierJPanel;
        } catch (\Throwable $jxN79263) {
            $jcN79263 = \JR::caught($jxN79263);
            if (($jcN79263 is \java\lang\Exception)) {
                $e = $jcN79263;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'createStripImageJMenuItemActionPerformed', $e);
            } else {
                throw $jxN79263;
            }
        }
    }
    public function okJButtonActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'okJButtonActionPerformed');
            $imageAnalysisResultsArray = \org\allbinary\media\image\analysis\ImageAnalysis::getInstance_0()->process_2($this->imageProcessorInput->getBufferedImageArray_0(), $this->getColorRangeInterface_0());
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1((new \org\allbinary\image\gui\ImageAnalysisResultsJPanel())->jinit_ImageAnalysisResultsJPanel_1($imageAnalysisResultsArray));
            $this->jPanel1->updateUI_0();
            $this->analysisActionJDialog->setVisible_1(false);
            self::$imageProcessorInputCompositeInterface = null;
        } catch (\Throwable $jxN79599) {
            $jcN79599 = \JR::caught($jxN79599);
            if (($jcN79599 is \java\lang\Exception)) {
                $e = $jcN79599;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'okJButtonActionPerformed', $e);
            } else {
                throw $jxN79599;
            }
        }
    }
    public function processingJMenuActionPerformed_1(dynamic $evt): void {
    }
    public function openImageJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'openImageJMenuItemActionPerformed');
            $this->fileJDialog->setVisible_1(true);
        } catch (\Throwable $jxN80115) {
            $jcN80115 = \JR::caught($jxN80115);
            if (($jcN80115 is \java\lang\Exception)) {
                $e = $jcN80115;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'openImageJMenuItemActionPerformed', $e);
            } else {
                throw $jxN80115;
            }
        }
    }
    public function onFiles_1(dynamic $files): void {
        try {
            $this->logUtil->putF_3((('Reading ' . (\JR::alen($files))) . ' files.'), $this, 'onFiles');
            \java\util\Arrays::sort_2($files, (new \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1())->jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0());
            $bufferedImageArray = \JR::newArray(\JR::alen($files), null);
            $index = 0;
            for (; ($index < \JR::alen($files)); $index = \JR::i32($index + 1)) {
                $bufferedImageArray->a[$index] = \javax\imageio\ImageIO::read_1($files->a[$index]);
                if (($bufferedImageArray->a[$index] === null)) {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Unable to read file: ' . \JR::str($files->a[$index]->getPath_0()))));
                }
            }
            $this->imageProcessorInput = (new \org\allbinary\media\image\ImageProcessorInput())->jinit_ImageProcessorInput_2($files, $bufferedImageArray);
            $this->fileJDialog->setVisible_1(false);
            if ((self::$imageProcessorInputCompositeInterface !== null)) {
                self::$imageProcessorInputCompositeInterface->setImageProcessorInput_1($this->imageProcessorInput);
            }
        } catch (\Throwable $jxN80352) {
            $jcN80352 = \JR::caught($jxN80352);
            if (($jcN80352 is \java\lang\Exception)) {
                $e = $jcN80352;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onFiles', $e);
            } else {
                throw $jxN80352;
            }
        }
    }
    public function fileJMenuActionPerformed_1(dynamic $evt): void {
    }
    public function analyzeJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'analyzeJMenuItemActionPerformed');
            $this->analysisActionJDialog->setVisible_1(true);
        } catch (\Throwable $jxN81152) {
            $jcN81152 = \JR::caught($jxN81152);
            if (($jcN81152 is \java\lang\Exception)) {
                $e = $jcN81152;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'analyzeJMenuItemActionPerformed', $e);
            } else {
                throw $jxN81152;
            }
        }
    }
    public function generateRotationSpriteJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'generateRotationSpriteJMenuItemActionPerformed');
            $spriteImageJPanel = (new \org\allbinary\image\gui\RotationSpriteImageJPanel())->jinit_RotationSpriteImageJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($spriteImageJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $spriteImageJPanel;
        } catch (\Throwable $jxN81389) {
            $jcN81389 = \JR::caught($jxN81389);
            if (($jcN81389 is \java\lang\Exception)) {
                $e = $jcN81389;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateRotationSpriteJMenuItemActionPerformed', $e);
            } else {
                throw $jxN81389;
            }
        }
    }
    public function generateSpriteSplitterMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'generateRotationSpriteJMenuItemActionPerformed');
            $imageJPanel = (new \org\allbinary\image\gui\SpriteSplitterImageJPanel())->jinit_SpriteSplitterImageJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($imageJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $imageJPanel;
        } catch (\Throwable $jxN81762) {
            $jcN81762 = \JR::caught($jxN81762);
            if (($jcN81762 is \java\lang\Exception)) {
                $e = $jcN81762;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateRotationMenuItemActionPerformed', $e);
            } else {
                throw $jxN81762;
            }
        }
    }
    public function generateRotationMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'generateRotationSpriteJMenuItemActionPerformed');
            $rotationImageJPanel = (new \org\allbinary\image\gui\RotationImageJPanel())->jinit_RotationImageJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($rotationImageJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $rotationImageJPanel;
        } catch (\Throwable $jxN82135) {
            $jcN82135 = \JR::caught($jxN82135);
            if (($jcN82135 is \java\lang\Exception)) {
                $e = $jcN82135;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateRotationMenuItemActionPerformed', $e);
            } else {
                throw $jxN82135;
            }
        }
    }
    public function scaleImagesJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'scaleImagesJMenuItemActionPerformed');
            $resizeImageJPanel = (new \org\allbinary\image\gui\ResizeImageJPanel())->jinit_ResizeImageJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($resizeImageJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $resizeImageJPanel;
        } catch (\Throwable $jxN82508) {
            $jcN82508 = \JR::caught($jxN82508);
            if (($jcN82508 is \java\lang\Exception)) {
                $e = $jcN82508;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'scaleImagesJMenuItemActionPerformed', $e);
            } else {
                throw $jxN82508;
            }
        }
    }
    public function createIconsJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'createIconsJMenuItemActionPerformed');
            $createIconImagesJPanel = (new \org\allbinary\image\gui\CreateIconImagesJPanel())->jinit_CreateIconImagesJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($createIconImagesJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $createIconImagesJPanel;
        } catch (\Throwable $jxN82889) {
            $jcN82889 = \JR::caught($jxN82889);
            if (($jcN82889 is \java\lang\Exception)) {
                $e = $jcN82889;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'scaleImagesJMenuItemActionPerformed', $e);
            } else {
                throw $jxN82889;
            }
        }
    }
    public function canvasImagesJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'canvasImagesJMenuItemActionPerformed');
            $resizeImageJPanel = (new \org\allbinary\image\gui\CanvasImageJPanel())->jinit_CanvasImageJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($resizeImageJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $resizeImageJPanel;
        } catch (\Throwable $jxN83270) {
            $jcN83270 = \JR::caught($jxN83270);
            if (($jcN83270 is \java\lang\Exception)) {
                $e = $jcN83270;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'scaleImagesJMenuItemActionPerformed', $e);
            } else {
                throw $jxN83270;
            }
        }
    }
    public function generateMirrorSpriteMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'generateMirrorSpriteJMenuItemActionPerformed');
            $spriteImageJPanel = (new \org\allbinary\image\gui\MirrorSpriteImageJPanel())->jinit_MirrorSpriteImageJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($spriteImageJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $spriteImageJPanel;
        } catch (\Throwable $jxN83651) {
            $jcN83651 = \JR::caught($jxN83651);
            if (($jcN83651 is \java\lang\Exception)) {
                $e = $jcN83651;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateMirrorSpriteJMenuItemActionPerformed', $e);
            } else {
                throw $jxN83651;
            }
        }
    }
    public function mirrorJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'generateMirrorJMenuItemActionPerformed');
            $mirrorImageJPanel = (new \org\allbinary\image\gui\MirrorImageJPanel())->jinit_MirrorImageJPanel_1($this->imageProcessorInput);
            $this->jPanel1->removeAll_0();
            $this->jPanel1->add_1($mirrorImageJPanel);
            $this->jPanel1->updateUI_0();
            self::$imageProcessorInputCompositeInterface = $mirrorImageJPanel;
        } catch (\Throwable $jxN84006) {
            $jcN84006 = \JR::caught($jxN84006);
            if (($jcN84006 is \java\lang\Exception)) {
                $e = $jcN84006;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateMirrorJMenuItemActionPerformed', $e);
            } else {
                throw $jxN84006;
            }
        }
    }
    public function getColorRangeInterface_0(): dynamic {
        $colorRangeInterface = (new \org\allbinary\media\image\analysis\ColorRange())->jinit_ColorRange_0();
        $colorRangeInterface->setMinRed_1(\JN::intValue_0(\JR::box('Integer', $this->getMinRedJTextField_0()->getText_0())));
        $colorRangeInterface->setMaxRed_1(\JN::intValue_0(\JR::box('Integer', $this->getMaxRedJTextField_0()->getText_0())));
        $colorRangeInterface->setMinGreen_1(\JN::intValue_0(\JR::box('Integer', $this->getMinGreenJTextField_0()->getText_0())));
        $colorRangeInterface->setMaxGreen_1(\JN::intValue_0(\JR::box('Integer', $this->getMaxGreenJTextField_0()->getText_0())));
        $colorRangeInterface->setMinBlue_1(\JN::intValue_0(\JR::box('Integer', $this->getMinBlueJTextField_0()->getText_0())));
        $colorRangeInterface->setMaxBlue_1(\JN::intValue_0(\JR::box('Integer', $this->getMaxBlueJTextField_0()->getText_0())));
        return $colorRangeInterface;
    }
    public function getMaxBlueJTextField_0(): dynamic {
        return $this->maxBlueJTextField;
    }
    public function setMaxBlueJTextField_1(dynamic $maxBlueJTextField): void {
        $this->maxBlueJTextField = $this->maxBlueJTextField;
    }
    public function getMaxGreenJTextField_0(): dynamic {
        return $this->maxGreenJTextField;
    }
    public function setMaxGreenJTextField_1(dynamic $maxGreenJTextField): void {
        $this->maxGreenJTextField = $this->maxGreenJTextField;
    }
    public function getMaxRedJTextField_0(): dynamic {
        return $this->maxRedJTextField;
    }
    public function setMaxRedJTextField_1(dynamic $maxRedJTextField): void {
        $this->maxRedJTextField = $this->maxRedJTextField;
    }
    public function getMinBlueJTextField_0(): dynamic {
        return $this->minBlueJTextField;
    }
    public function setMinBlueJTextField_1(dynamic $minBlueJTextField): void {
        $this->minBlueJTextField = $this->minBlueJTextField;
    }
    public function getMinGreenJTextField_0(): dynamic {
        return $this->minGreenJTextField;
    }
    public function setMinGreenJTextField_1(dynamic $minGreenJTextField): void {
        $this->minGreenJTextField = $this->minGreenJTextField;
    }
    public function getMinRedJTextField_0(): dynamic {
        return $this->minRedJTextField;
    }
    public function setMinRedJTextField_1(dynamic $minRedJTextField): void {
        $this->minRedJTextField = $this->minRedJTextField;
    }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->okJButtonActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->fileJMenuActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->openImageJMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->processingJMenuActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->analyzeJMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->generateMirrorSpriteMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->generateRotationSpriteJMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->generateSpriteSplitterMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->generateRotationMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->createStripImageJMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->mirrorJMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->scaleImagesJMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->canvasImagesJMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->createIconsJMenuItemActionPerformed_1($evt);
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 extends \java\lang\Object_ implements \java\util\Comparator {
    public static bool $jci_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1) {
            return;
        }
        self::$jci_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 = true;
    }

    public function initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1(): this {
        return $this;
    }
        public function jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0(): this {
            $this->jinit_Object_0();
            $this->initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1();
            return $this;
        }
        public function compare_2(dynamic $file1, dynamic $file2): int {
            $fileNameIndexValue1 = $this->extractIndexNumberIfAnyFromFileName_1($file1->getName_0());
            $fileNameIndexValue2 = $this->extractIndexNumberIfAnyFromFileName_1($file2->getName_0());
            return \JR::i32($fileNameIndexValue1 - $fileNameIndexValue2);
        }
        public function extractIndexNumberIfAnyFromFileName_1(dynamic $name): int {
            $i = 0;
            try {
                $start = \JR::i32(\JS::lastIndexOf_1($name, 95) + 1);
                $end = \JS::lastIndexOf_1($name, 46);
                $number = \JS::substring_2($name, $start, $end);
                $i = \java\lang\Integer::parseInt_1($number);
            } catch (\Throwable $jxN89320) {
                $jcN89320 = \JR::caught($jxN89320);
                if (($jcN89320 is \java\lang\Exception)) {
                    $e = $jcN89320;
                $i = 0;
                } else {
                    throw $jxN89320;
                }
            }
            return $i;
        }
}

<<__DynamicallyCallable>>
function jclinit_ImageToolJFrame(): void {
    \org\allbinary\image\gui\ImageToolJFrame::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14::jclinit();
    \org\allbinary\image\gui\ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1::jclinit();
}

