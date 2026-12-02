// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration;

class GenericModuleConfigurationJPanel extends \javax\swing\JPanel implements \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationInterface {
    public dynamic $logUtil = null;
    public dynamic $stringUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $genericProfiles = null;
    public dynamic $selectedGenericProfile = null;
    public dynamic $blankGenericProfileActionsJPanel = null;
    public dynamic $buttonGroup2 = null;
    public dynamic $captureComparisonJCheckBox = null;
    public dynamic $captureMotionAnalysisJCheckBox = null;
    public dynamic $deleteProfileJButton = null;
    public dynamic $genericJTabbedPane = null;
    public dynamic $genericProfilesJList = null;
    public dynamic $genericProfilesJPanel = null;
    public dynamic $genericProfilesJScrollPane = null;
    public dynamic $jLabel1 = null;
    public dynamic $jLabel2 = null;
    public dynamic $jLabel3 = null;
    public dynamic $jPanel1 = null;
    public dynamic $newProfileJButton = null;
    public dynamic $newProfileJDialog = null;
    public dynamic $newProfileNameJLabel = null;
    public dynamic $newProfileNameJTextField = null;
    public dynamic $okNewProfileJButton = null;
    public dynamic $savedCaptureJRadioButton = null;
    public dynamic $screenCaptureJRadioButton = null;
    public static bool $jci_GenericModuleConfigurationJPanel = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel = true;
    }

    public function initFields_GenericModuleConfigurationJPanel(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_GenericModuleConfigurationJPanel_0(): this {
        $this->jinit_JPanel_0();
        $this->initFields_GenericModuleConfigurationJPanel();
        $this->initComponents_0();
        $this->setGenericProfiles_1((new \org\allbinary\input\automation\module\generic\configuration\profile\GenericProfiles())->jinit_GenericProfiles_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfiles::$DEFAULT_FILE));
        $this->selectFirstElement_0();
        return $this;
    }
    public function initComponents_0(): void {
        $this->newProfileJDialog = (new \javax\swing\JDialog())->jinit_JDialog_0();
        $this->okNewProfileJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->newProfileNameJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->newProfileNameJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->buttonGroup2 = (new \javax\swing\ButtonGroup())->jinit_ButtonGroup_0();
        $this->genericJTabbedPane = (new \javax\swing\JTabbedPane())->jinit_JTabbedPane_0();
        $this->genericProfilesJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->genericProfilesJScrollPane = (new \javax\swing\JScrollPane())->jinit_JScrollPane_0();
        $this->genericProfilesJList = (new \javax\swing\JList())->jinit_JList_0();
        $this->newProfileJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->deleteProfileJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jPanel1 = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->screenCaptureJRadioButton = (new \javax\swing\JRadioButton())->jinit_JRadioButton_0();
        $this->jLabel1 = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->jLabel2 = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->savedCaptureJRadioButton = (new \javax\swing\JRadioButton())->jinit_JRadioButton_0();
        $this->captureMotionAnalysisJCheckBox = (new \javax\swing\JCheckBox())->jinit_JCheckBox_0();
        $this->captureComparisonJCheckBox = (new \javax\swing\JCheckBox())->jinit_JCheckBox_0();
        $this->jLabel3 = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->blankGenericProfileActionsJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->newProfileJDialog->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(250, 150));
        $this->newProfileJDialog->setResizable_1(false);
        $this->okNewProfileJButton->setText_1('Ok');
        $this->okNewProfileJButton->addActionListener_1((new \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1())->jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1($this));
        $this->newProfileNameJLabel->setText_1('New Profile Name');
        $newProfileJDialogLayout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->newProfileJDialog->getContentPane_0());
        $this->newProfileJDialog->getContentPane_0()->setLayout_1($newProfileJDialogLayout);
        $newProfileJDialogLayout->setHorizontalGroup_1($newProfileJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($newProfileJDialogLayout->createSequentialGroup_0()->addGroup_1($newProfileJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($newProfileJDialogLayout->createSequentialGroup_0()->addGap_3(80, 80, 80)->addComponent_1($this->newProfileNameJLabel))->addGroup_1($newProfileJDialogLayout->createSequentialGroup_0()->addGap_3(30, 30, 30)->addComponent_4($this->newProfileNameJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, 180, \javax\swing\GroupLayout::$PREFERRED_SIZE))->addGroup_1($newProfileJDialogLayout->createSequentialGroup_0()->addGap_3(100, 100, 100)->addComponent_1($this->okNewProfileJButton)))->addContainerGap_2(35, \java\lang\Short::$MAX_VALUE)));
        $newProfileJDialogLayout->setVerticalGroup_1($newProfileJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($newProfileJDialogLayout->createSequentialGroup_0()->addGap_3(10, 10, 10)->addComponent_1($this->newProfileNameJLabel)->addGap_3(16, 16, 16)->addComponent_4($this->newProfileNameJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addGap_3(20, 20, 20)->addComponent_1($this->okNewProfileJButton)));
        $this->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        $this->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(400, 300));
        $this->setPreferredSize_1((new \java\awt\Dimension())->jinit_Dimension_2(700, 700));
        $this->genericJTabbedPane->setToolTipText_1($this->stringUtil->EMPTY_STRING);
        $this->genericJTabbedPane->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(800, 600));
        $this->genericProfilesJPanel->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(400, 300));
        $this->genericProfilesJPanel->setPreferredSize_1((new \java\awt\Dimension())->jinit_Dimension_2(0, 0));
        $this->genericProfilesJList->addListSelectionListener_1((new \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2())->jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1($this));
        $this->genericProfilesJScrollPane->setViewportView_1($this->genericProfilesJList);
        $this->newProfileJButton->setText_1('New');
        $this->newProfileJButton->setToolTipText_1('Creates a new profile');
        $this->newProfileJButton->addActionListener_1((new \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3())->jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1($this));
        $this->deleteProfileJButton->setText_1('Delete');
        $this->deleteProfileJButton->setToolTipText_1('Deletes the selected profile');
        $this->deleteProfileJButton->addActionListener_1((new \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4())->jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1($this));
        $this->jPanel1->setPreferredSize_1((new \java\awt\Dimension())->jinit_Dimension_2(1000, 100));
        $this->screenCaptureJRadioButton->setText_1('Screen Captures');
        $this->screenCaptureJRadioButton->setToolTipText_1('Records the screen into memory for logical processing');
        $this->screenCaptureJRadioButton->setBorder_1(\javax\swing\BorderFactory::createEmptyBorder_4(0, 0, 0, 0));
        $this->screenCaptureJRadioButton->setMargin_1((new \java\awt\Insets())->jinit_Insets_4(0, 0, 0, 0));
        $this->screenCaptureJRadioButton->addActionListener_1((new \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5())->jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1($this));
        $this->jLabel1->setText_1('Profile Options');
        $this->jLabel2->setText_1('Process From:');
        $this->savedCaptureJRadioButton->setText_1('Saved Images');
        $this->savedCaptureJRadioButton->setToolTipText_1('Loads images from files for logical processing.  Usually for debugging your profile actions');
        $this->savedCaptureJRadioButton->setBorder_1(\javax\swing\BorderFactory::createEmptyBorder_4(0, 0, 0, 0));
        $this->savedCaptureJRadioButton->setMargin_1((new \java\awt\Insets())->jinit_Insets_4(0, 0, 0, 0));
        $this->savedCaptureJRadioButton->addActionListener_1((new \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6())->jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1($this));
        $this->captureMotionAnalysisJCheckBox->setText_1('Motion Analysis');
        $this->captureMotionAnalysisJCheckBox->setToolTipText_1('Uses image comparison and contraints to locate moving objects');
        $this->captureMotionAnalysisJCheckBox->setBorder_1(\javax\swing\BorderFactory::createEmptyBorder_4(0, 0, 0, 0));
        $this->captureMotionAnalysisJCheckBox->setMargin_1((new \java\awt\Insets())->jinit_Insets_4(0, 0, 0, 0));
        $this->captureMotionAnalysisJCheckBox->addActionListener_1((new \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7())->jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1($this));
        $this->captureComparisonJCheckBox->setText_1('Comparison');
        $this->captureComparisonJCheckBox->setToolTipText_1('Compares the last two input images for multi image logic');
        $this->captureComparisonJCheckBox->setBorder_1(\javax\swing\BorderFactory::createEmptyBorder_4(0, 0, 0, 0));
        $this->captureComparisonJCheckBox->setMargin_1((new \java\awt\Insets())->jinit_Insets_4(0, 0, 0, 0));
        $this->captureComparisonJCheckBox->addActionListener_1((new \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8())->jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1($this));
        $this->jLabel3->setText_1('Image Processing:');
        $this->jLabel3->setToolTipText_1('Turns on/off various extended image processing');
        $jPanel1Layout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->jPanel1);
        $this->jPanel1->setLayout_1($jPanel1Layout);
        $jPanel1Layout->setHorizontalGroup_1($jPanel1Layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($jPanel1Layout->createSequentialGroup_0()->addGroup_1($jPanel1Layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_1($this->screenCaptureJRadioButton)->addComponent_1($this->jLabel1)->addComponent_1($this->jLabel2)->addComponent_1($this->savedCaptureJRadioButton)->addComponent_1($this->captureMotionAnalysisJCheckBox)->addComponent_1($this->captureComparisonJCheckBox)->addComponent_1($this->jLabel3))->addContainerGap_2(22, \java\lang\Short::$MAX_VALUE)));
        $jPanel1Layout->setVerticalGroup_1($jPanel1Layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($jPanel1Layout->createSequentialGroup_0()->addComponent_1($this->jLabel1)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_1($this->jLabel2)->addGap_3(7, 7, 7)->addComponent_1($this->screenCaptureJRadioButton)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_1($this->savedCaptureJRadioButton)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_1($this->jLabel3)->addGap_3(7, 7, 7)->addComponent_1($this->captureComparisonJCheckBox)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_1($this->captureMotionAnalysisJCheckBox)->addContainerGap_2(106, \java\lang\Short::$MAX_VALUE)));
        $genericProfilesJPanelLayout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->genericProfilesJPanel);
        $this->genericProfilesJPanel->setLayout_1($genericProfilesJPanelLayout);
        $genericProfilesJPanelLayout->setHorizontalGroup_1($genericProfilesJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($genericProfilesJPanelLayout->createSequentialGroup_0()->addGroup_1($genericProfilesJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($genericProfilesJPanelLayout->createSequentialGroup_0()->addComponent_1($this->newProfileJButton)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_1($this->deleteProfileJButton))->addGroup_1($genericProfilesJPanelLayout->createSequentialGroup_0()->addComponent_4($this->genericProfilesJScrollPane, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_4($this->jPanel1, \javax\swing\GroupLayout::$DEFAULT_SIZE, 119, \java\lang\Short::$MAX_VALUE)))->addContainerGap_0()));
        $genericProfilesJPanelLayout->setVerticalGroup_1($genericProfilesJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($genericProfilesJPanelLayout->createSequentialGroup_0()->addGroup_1($genericProfilesJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->newProfileJButton)->addComponent_1($this->deleteProfileJButton))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($genericProfilesJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_4($this->jPanel1, \javax\swing\GroupLayout::$DEFAULT_SIZE, 246, \java\lang\Short::$MAX_VALUE)->addComponent_4($this->genericProfilesJScrollPane, \javax\swing\GroupLayout::$DEFAULT_SIZE, 246, \java\lang\Short::$MAX_VALUE))));
        $this->genericJTabbedPane->addTab_2('Profiles', $this->genericProfilesJPanel);
        $blankGenericProfileActionsJPanelLayout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->blankGenericProfileActionsJPanel);
        $this->blankGenericProfileActionsJPanel->setLayout_1($blankGenericProfileActionsJPanelLayout);
        $blankGenericProfileActionsJPanelLayout->setHorizontalGroup_1($blankGenericProfileActionsJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 395, \java\lang\Short::$MAX_VALUE));
        $blankGenericProfileActionsJPanelLayout->setVerticalGroup_1($blankGenericProfileActionsJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 275, \java\lang\Short::$MAX_VALUE));
        $this->genericJTabbedPane->addTab_2('Actions', $this->blankGenericProfileActionsJPanel);
        $this->add_1($this->genericJTabbedPane);
    }
    public function savedCaptureJRadioButtonActionPerformed_1(dynamic $evt): void {
        try {
            if ($this->savedCaptureJRadioButton->isSelected_0()) {
                $this->logUtil->putF_3('Selected', $this, 'savedCaptureJRadioButtonActionPerformed');
                $this->getSelectedGenericProfile_0()->add_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$SAVED_CAPTURE);
                $this->getSelectedGenericProfile_0()->remove_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$SCREEN_CAPTURE);
                $this->screenCaptureJRadioButton->setSelected_1(false);
                $this->getGenericProfiles_0()->save_0();
            }
        } catch (\Throwable $jxN77203) {
            $jcN77203 = \JR::caught($jxN77203);
            if (($jcN77203 is \java\lang\Exception)) {
                $e = $jcN77203;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'savedCaptureJRadioButtonActionPerformed', $e);
            } else {
                throw $jxN77203;
            }
        }
    }
    public function screenCaptureJRadioButtonActionPerformed_1(dynamic $evt): void {
        try {
            if ($this->screenCaptureJRadioButton->isSelected_0()) {
                $this->logUtil->putF_3('Selected', $this, 'screenCaptureJRadioButtonActionPerformed');
                $this->getSelectedGenericProfile_0()->add_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$SCREEN_CAPTURE);
                $this->getSelectedGenericProfile_0()->remove_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$SAVED_CAPTURE);
                $this->savedCaptureJRadioButton->setSelected_1(false);
                $this->getGenericProfiles_0()->save_0();
            }
        } catch (\Throwable $jxN77577) {
            $jcN77577 = \JR::caught($jxN77577);
            if (($jcN77577 is \java\lang\Exception)) {
                $e = $jcN77577;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'screenCaptureJRadioButtonActionPerformed', $e);
            } else {
                throw $jxN77577;
            }
        }
    }
    public function captureMotionAnalysisJCheckBoxActionPerformed_1(dynamic $evt): void {
        try {
            if ($this->captureMotionAnalysisJCheckBox->isSelected_0()) {
                $this->getSelectedGenericProfile_0()->add_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$MOTION);
            } else {
                $this->getSelectedGenericProfile_0()->remove_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$MOTION);
            }
            $this->getGenericProfiles_0()->save_0();
        } catch (\Throwable $jxN77951) {
            $jcN77951 = \JR::caught($jxN77951);
            if (($jcN77951 is \java\lang\Exception)) {
                $e = $jcN77951;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'captureComparisonJCheckBoxActionPerformed', $e);
            } else {
                throw $jxN77951;
            }
        }
    }
    public function captureComparisonJCheckBoxActionPerformed_1(dynamic $evt): void {
        try {
            if ($this->captureComparisonJCheckBox->isSelected_0()) {
                $this->getSelectedGenericProfile_0()->add_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$COMPARISON);
            } else {
                $this->getSelectedGenericProfile_0()->remove_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$COMPARISON);
            }
            $this->getGenericProfiles_0()->save_0();
        } catch (\Throwable $jxN78265) {
            $jcN78265 = \JR::caught($jxN78265);
            if (($jcN78265 is \java\lang\Exception)) {
                $e = $jcN78265;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'captureComparisonJCheckBoxActionPerformed', $e);
            } else {
                throw $jxN78265;
            }
        }
    }
    public function updateProfileUI_1(dynamic $profileNameString): void {
        $this->getBlankGenericProfileActionsJPanel_0()->removeAll_0();
        if (($profileNameString !== null)) {
            $genericProfileActionsJPanel = (new \org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActionsJPanel())->jinit_GenericProfileActionsJPanel_0();
            $this->setSelectedGenericProfile_1($this->getGenericProfiles_0()->get_1($profileNameString));
            $this->getSelectedGenericProfile_0()->setGenericProfileActions_1((new \org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActions())->jinit_GenericProfileActions_2($genericProfileActionsJPanel, $profileNameString));
            $genericProfileActionsJPanel->setGenericProfileActions_1($this->getSelectedGenericProfile_0()->getGenericProfileActions_0());
            $genericProfileActionsJPanel->selectFirstElement_0();
            $layout = $this->getBlankGenericProfileActionsJPanel_0()->getLayout_0();
            $layout->setHorizontalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 395, \java\lang\Short::$MAX_VALUE)->addComponent_4($genericProfileActionsJPanel, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE));
            $layout->setVerticalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 256, \java\lang\Short::$MAX_VALUE)->addComponent_4($genericProfileActionsJPanel, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE));
            $this->updateProfileOptions_0();
            $this->logUtil->putF_3('Setting Configuration Profile JPanel', $this, 'updateProfileUI');
        } else {
            $this->logUtil->putF_3('Null Configuration Profile', $this, 'updateProfileUI');
        }
    }
    public function selectFirstElement_0(): void {
        $this->genericProfilesJList->setModel_1($this->getGenericProfiles_0()->getDefaultListModelHelper_0()->getListModel_0());
        if (($this->genericProfilesJList->getModel_0()->getSize_0() > 0)) {
            $this->genericProfilesJList->setSelectedValue_2($this->genericProfilesJList->getModel_0()->getElementAt_1(0), true);
            $this->updateProfileUI_1($this->genericProfilesJList->getModel_0()->getElementAt_1(0));
        }
    }
    public function updateProfileOptions_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, 'updateProfileOptions');
        $genericProfile = $this->getSelectedGenericProfile_0();
        $vector = $genericProfile->getGenericProfileDataWorkerTypeVector_0();
        $this->screenCaptureJRadioButton->setSelected_1(false);
        $this->savedCaptureJRadioButton->setSelected_1(false);
        $this->captureComparisonJCheckBox->setSelected_1(false);
        $this->captureMotionAnalysisJCheckBox->setSelected_1(false);
        $size = $vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $genericProfileDataWorkerType = $vector->get_1($index);
            $this->logUtil->putF_3(((\JR::s($genericProfile->getName_0()) . ' has GenericProfileDataWorkerType: ') . \JR::s($genericProfileDataWorkerType->toString_0())), $this, 'updateProfileOptions');
            if ((\JR::same($genericProfileDataWorkerType, \org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$SCREEN_CAPTURE))) {
                $this->logUtil->putF_3('Screen Capture Selected', $this, 'updateProfileOptions');
                $this->screenCaptureJRadioButton->setSelected_1(true);
            } else if ((\JR::same($genericProfileDataWorkerType, \org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$SAVED_CAPTURE))) {
                $this->logUtil->putF_3('Saved Capture Selected', $this, 'updateProfileOptions');
                $this->savedCaptureJRadioButton->setSelected_1(true);
            } else if ((\JR::same($genericProfileDataWorkerType, \org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$COMPARISON))) {
                $this->logUtil->putF_3('Checking Comparison Box', $this, 'updateProfileOptions');
                $this->captureComparisonJCheckBox->setSelected_1(true);
            } else if ((\JR::same($genericProfileDataWorkerType, \org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$MOTION))) {
                $this->logUtil->putF_3('Checking Motion Box', $this, 'updateProfileOptions');
                $this->captureMotionAnalysisJCheckBox->setSelected_1(true);
            }
        }
        if (((!$this->screenCaptureJRadioButton->isSelected_0()) && (!$this->savedCaptureJRadioButton->isSelected_0()))) {
            $this->screenCaptureJRadioButton->setSelected_1(true);
            $this->getSelectedGenericProfile_0()->add_1(\org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerType::$SCREEN_CAPTURE);
        }
        $this->logUtil->putF_3($this->commonStrings->END, $this, 'updateProfileOptions');
    }
    public function getBlankGenericProfileActionsJPanel_0(): dynamic {
        return $this->blankGenericProfileActionsJPanel;
    }
    public function setBlankGenericProfileActionsJPanel_1(dynamic $blankGenericProfileActionsJPanel): void {
        $this->blankGenericProfileActionsJPanel = $blankGenericProfileActionsJPanel;
    }
    public function getGenericProfiles_0(): dynamic {
        return $this->genericProfiles;
    }
    public function setGenericProfiles_1(dynamic $genericProfiles): void {
        $this->genericProfiles = $genericProfiles;
    }
    public function getSelectedGenericProfile_0(): dynamic {
        return $this->selectedGenericProfile;
    }
    public function setSelectedGenericProfile_1(dynamic $selectedGenericProfile): void {
        $this->selectedGenericProfile = $selectedGenericProfile;
    }
    public function genericProfilesJListValueChanged_1(dynamic $evt): void {
        try {
            $profileNameString = $this->genericProfilesJList->getSelectedValue_0();
            $this->updateProfileUI_1($profileNameString);
        } catch (\Throwable $jxN81194) {
            $jcN81194 = \JR::caught($jxN81194);
            if (($jcN81194 is \java\lang\Exception)) {
                $e = $jcN81194;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'genericProfilesJListValueChanged', $e);
            } else {
                throw $jxN81194;
            }
        }
    }
    public function deleteProfileJButtonActionPerformed_1(dynamic $evt): void {
        try {
            $anyType = $this->genericProfilesJList->getSelectedValues_0();
            $index = 0;
            for (; ($index < \JR::alen($anyType)); $index = \JR::i32($index + 1)) {
                $nextSelectedValueString = $anyType->a[$index];
                $this->getGenericProfiles_0()->remove_1($nextSelectedValueString);
            }
            $this->selectFirstElement_0();
        } catch (\Throwable $jxN81444) {
            $jcN81444 = \JR::caught($jxN81444);
            if (($jcN81444 is \java\lang\Exception)) {
                $e = $jcN81444;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'deleteProfileJButtonActionPerformed', $e);
            } else {
                throw $jxN81444;
            }
        }
    }
    public function okNewProfileJButtonActionPerformed_1(dynamic $evt): void {
        try {
            $newProfileName = $this->newProfileNameJTextField->getText_0();
            $this->getGenericProfiles_0()->add_1($newProfileName);
            $this->genericProfilesJList->setModel_1($this->getGenericProfiles_0()->getDefaultListModelHelper_0()->getListModel_0());
            $this->genericProfilesJList->setSelectedValue_2($newProfileName, true);
            $this->newProfileJDialog->setVisible_1(false);
            $this->updateProfileUI_1($newProfileName);
        } catch (\Throwable $jxN81855) {
            $jcN81855 = \JR::caught($jxN81855);
            if (($jcN81855 is \java\lang\Exception)) {
                $e = $jcN81855;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'okNewProfileJButtonActionPerformed', $e);
            } else {
                throw $jxN81855;
            }
        }
    }
    public function newProfileJButtonActionPerformed_1(dynamic $evt): void {
        $this->newProfileJDialog->setVisible_1(true);
    }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 = true;
    }

    public function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->okNewProfileJButtonActionPerformed_1($evt);
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 extends \java\lang\Object_ implements \javax\swing\event\ListSelectionListener {
    public dynamic $jouter = null;
    public static bool $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 = true;
    }

    public function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2(): this {
        return $this;
    }
        public function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2();
            $this->jouter = $jouter;
            return $this;
        }
        public function valueChanged_1(dynamic $evt): void {
            $this->jouter->genericProfilesJListValueChanged_1($evt);
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 = true;
    }

    public function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3(): this {
        return $this;
    }
        public function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->newProfileJButtonActionPerformed_1($evt);
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 = true;
    }

    public function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4(): this {
        return $this;
    }
        public function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->deleteProfileJButtonActionPerformed_1($evt);
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 = true;
    }

    public function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5(): this {
        return $this;
    }
        public function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->screenCaptureJRadioButtonActionPerformed_1($evt);
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 = true;
    }

    public function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6(): this {
        return $this;
    }
        public function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->savedCaptureJRadioButtonActionPerformed_1($evt);
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 = true;
    }

    public function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7(): this {
        return $this;
    }
        public function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->captureMotionAnalysisJCheckBoxActionPerformed_1($evt);
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 = false;

    public static function jclinit(): void {
        if (self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8) {
            return;
        }
        self::$jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 = true;
    }

    public function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8(): this {
        return $this;
    }
        public function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->captureComparisonJCheckBoxActionPerformed_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_GenericModuleConfigurationJPanel(): void {
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8::jclinit();
}

