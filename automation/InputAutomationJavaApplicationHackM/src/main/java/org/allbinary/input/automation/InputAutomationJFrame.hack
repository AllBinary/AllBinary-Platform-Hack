// Generated Code Do Not Modify
namespace org\allbinary\input\automation;

class InputAutomationJFrame extends \javax\swing\JFrame implements \bundle\input\automation\module\configuration\InputAutomationConfigurationModuleChangeListener, \bundle\input\automation\robot\InputAutomationRobotChangeListener, \javax\help\event\HelpSetListener {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $inputAutomationModuleConfigurations = null;
    public dynamic $inputAutomationModuleFactory = null;
    public dynamic $inputAutomationModuleInterface = null;
    public dynamic $runnableInterface = null;
    public dynamic $thread = null;
    public dynamic $helpSet = null;
    public dynamic $uri = null;
    public dynamic $aboutJMenuItem = null;
    public dynamic $automationModuleConfigurationJPanel = null;
    public dynamic $gameRobotJTabbedPane = null;
    public dynamic $helpJMenuItem = null;
    public dynamic $inputAutomationModuleJList = null;
    public dynamic $inputAutomationModuleJPanel = null;
    public dynamic $jScrollPane1 = null;
    public dynamic $mainJMenuBar = null;
    public dynamic $modulesJMenuItem = null;
    public dynamic $noModuleSelectedJDialog = null;
    public dynamic $noModuleSelectedJLabel = null;
    public dynamic $optionsJMenu = null;
    public dynamic $processingJMenu = null;
    public dynamic $startJMenuItem = null;
    public dynamic $stopJMenuItem = null;
    public dynamic $stopOnFocusJCheckBoxMenuItem = null;
    public dynamic $subscriptionJMenuItem = null;
    public dynamic $toolsJMenu = null;
    public dynamic $updatesJMenuItem = null;
    public static bool $jci_InputAutomationJFrame = false;
    public static dynamic $INPUTAUTOMATION_JFRAME = null;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame) {
            return;
        }
        self::$jci_InputAutomationJFrame = true;
    }

    public function initFields_InputAutomationJFrame(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->inputAutomationModuleConfigurations = (new \org\allbinary\input\automation\module\configuration\InputAutomationModuleConfigurations())->jinit_InputAutomationModuleConfigurations_0();
        $this->uri = (new \java\net\URI())->jinit_URI_1('http://geocities.com/allbinary/');
        return $this;
    }
    public function jinit_InputAutomationJFrame_0(): this {
        $this->jinit_JFrame_0();
        $this->initFields_InputAutomationJFrame();
        $this->initComponents_0();
        $url = \JR::getClass($this)->getResource_1('/help/Help.hs');
        $this->logUtil->putF_3(('URL: ' . \JR::str($url)), $this, $this->commonStrings->CONSTRUCTOR);
        $this->helpSet = \org\allbinary\logic\java\help\JavaHelpUtil::getInstance_0()->getHelpSet_1($url);
        $url = \JR::getClass($this)->getResource_1('/resources/allbinaryicon8bit.jpg');
        $imageIcon = (new \javax\swing\ImageIcon())->jinit_ImageIcon_1($url);
        $this->setIconImage_1($imageIcon->getImage_0());
        $this->init_0();
        return $this;
    }
    public function helpSetAdded_1(dynamic $helpSetEvent): void {
        $this->helpSet->add_1($helpSetEvent->getHelpSet_0());
    }
    public function helpSetRemoved_1(dynamic $helpSetEvent): void {
        $this->helpSet->remove_1($helpSetEvent->getHelpSet_0());
    }
    public function init_0(): void {
        $inputAutomationConfigurationFactory = \org\allbinary\input\automation\configuration\InputAutomationConfigurationFactory::getInstance_0();
        $inputAutomationConfigurationFactory->init_1(\org\allbinary\logic\system\security\licensing\InputAutomationClientInformationFactory::getInstance_0());
        $inputAutomationModuleConfigurationList = $inputAutomationConfigurationFactory->inputAutomationConfiguration->getInputAutomationModuleConfigurationList_0();
        if (($inputAutomationModuleConfigurationList === null)) {
        } else {
            $this->inputAutomationModuleConfigurations = (new \org\allbinary\input\automation\module\configuration\InputAutomationModuleConfigurations())->jinit_InputAutomationModuleConfigurations_1($inputAutomationModuleConfigurationList);
        }
        $this->inputAutomationModuleFactory = (new \org\allbinary\input\automation\module\InputAutomationModuleFactoryFactory())->jinit_InputAutomationModuleFactoryFactory_2($this->inputAutomationModuleConfigurations, $this);
        ((new \org\allbinary\gui\swing\workers\JListSwingWorker())->jinit_JListSwingWorker_2($this->inputAutomationModuleJList, $this->inputAutomationModuleFactory->getListModel_0()))->execute_0();
        $this->gameRobotJTabbedPane->setEnabledAt_2(1, false);
        $this->gameRobotJTabbedPane->setSelectedIndex_1(0);
    }
    public function initComponents_0(): void {
        $this->noModuleSelectedJDialog = (new \javax\swing\JDialog())->jinit_JDialog_0();
        $this->noModuleSelectedJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->gameRobotJTabbedPane = (new \javax\swing\JTabbedPane())->jinit_JTabbedPane_0();
        $this->inputAutomationModuleJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->jScrollPane1 = (new \javax\swing\JScrollPane())->jinit_JScrollPane_0();
        $this->inputAutomationModuleJList = (new \javax\swing\JList())->jinit_JList_0();
        $this->automationModuleConfigurationJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->mainJMenuBar = (new \javax\swing\JMenuBar())->jinit_JMenuBar_0();
        $this->processingJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->startJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->stopJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->optionsJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->stopOnFocusJCheckBoxMenuItem = (new \javax\swing\JCheckBoxMenuItem())->jinit_JCheckBoxMenuItem_0();
        $this->toolsJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->helpJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->updatesJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->subscriptionJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->modulesJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->aboutJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->noModuleSelectedJDialog->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(200, 100));
        $this->noModuleSelectedJLabel->setText_1('Please Select A Module');
        $noModuleSelectedJDialogLayout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->noModuleSelectedJDialog->getContentPane_0());
        $this->noModuleSelectedJDialog->getContentPane_0()->setLayout_1($noModuleSelectedJDialogLayout);
        $noModuleSelectedJDialogLayout->setHorizontalGroup_1($noModuleSelectedJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($noModuleSelectedJDialogLayout->createSequentialGroup_0()->addContainerGap_0()->addComponent_1($this->noModuleSelectedJLabel)->addContainerGap_2(\javax\swing\GroupLayout::$DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)));
        $noModuleSelectedJDialogLayout->setVerticalGroup_1($noModuleSelectedJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_5($this->noModuleSelectedJLabel, \javax\swing\GroupLayout::$Alignment->TRAILING, \javax\swing\GroupLayout::$DEFAULT_SIZE, 48, \java\lang\Short::$MAX_VALUE));
        $this->setDefaultCloseOperation_1(\javax\swing\WindowConstants::$EXIT_ON_CLOSE);
        $this->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(325, 215));
        $this->setResizable_1(false);
        $this->addWindowFocusListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1_1($this));
        $this->addFocusListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2_1($this));
        $this->gameRobotJTabbedPane->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(320, 200));
        $this->inputAutomationModuleJList->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(200, 0));
        $this->inputAutomationModuleJList->addListSelectionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3_1($this));
        $this->jScrollPane1->setViewportView_1($this->inputAutomationModuleJList);
        $inputAutomationModuleJPanelLayout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->inputAutomationModuleJPanel);
        $this->inputAutomationModuleJPanel->setLayout_1($inputAutomationModuleJPanelLayout);
        $inputAutomationModuleJPanelLayout->setHorizontalGroup_1($inputAutomationModuleJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($inputAutomationModuleJPanelLayout->createSequentialGroup_0()->addComponent_4($this->jScrollPane1, \javax\swing\GroupLayout::$PREFERRED_SIZE, 199, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addContainerGap_2(367, \java\lang\Short::$MAX_VALUE)));
        $inputAutomationModuleJPanelLayout->setVerticalGroup_1($inputAutomationModuleJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($inputAutomationModuleJPanelLayout->createSequentialGroup_0()->addComponent_4($this->jScrollPane1, \javax\swing\GroupLayout::$PREFERRED_SIZE, 330, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addContainerGap_2(\javax\swing\GroupLayout::$DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)));
        $this->gameRobotJTabbedPane->addTab_2('Modules', $this->inputAutomationModuleJPanel);
        $automationModuleConfigurationJPanelLayout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->automationModuleConfigurationJPanel);
        $this->automationModuleConfigurationJPanel->setLayout_1($automationModuleConfigurationJPanelLayout);
        $automationModuleConfigurationJPanelLayout->setHorizontalGroup_1($automationModuleConfigurationJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 566, \java\lang\Short::$MAX_VALUE));
        $automationModuleConfigurationJPanelLayout->setVerticalGroup_1($automationModuleConfigurationJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 334, \java\lang\Short::$MAX_VALUE));
        $this->gameRobotJTabbedPane->addTab_2('Configuration', $this->automationModuleConfigurationJPanel);
        $this->processingJMenu->setText_1('Processing');
        $this->processingJMenu->setToolTipText_1('Set module processing state');
        $this->startJMenuItem->setText_1($this->commonStrings->START);
        $this->startJMenuItem->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4_1($this));
        $this->processingJMenu->add_1($this->startJMenuItem);
        $this->stopJMenuItem->setText_1('Stop');
        $this->stopJMenuItem->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5_1($this));
        $this->processingJMenu->add_1($this->stopJMenuItem);
        $this->mainJMenuBar->add_1($this->processingJMenu);
        $this->optionsJMenu->setText_1('Options');
        $this->optionsJMenu->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6_1($this));
        $this->stopOnFocusJCheckBoxMenuItem->setSelected_1(true);
        $this->stopOnFocusJCheckBoxMenuItem->setEnabled_1(false);
        $this->stopOnFocusJCheckBoxMenuItem->setLabel_1('Stop Module On Focus');
        $this->stopOnFocusJCheckBoxMenuItem->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7_1($this));
        $this->optionsJMenu->add_1($this->stopOnFocusJCheckBoxMenuItem);
        $this->mainJMenuBar->add_1($this->optionsJMenu);
        $this->toolsJMenu->setText_1('Help');
        $this->helpJMenuItem->setText_1('Help');
        $this->helpJMenuItem->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8_1($this));
        $this->toolsJMenu->add_1($this->helpJMenuItem);
        $this->updatesJMenuItem->setText_1('Updates');
        $this->updatesJMenuItem->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9_1($this));
        $this->toolsJMenu->add_1($this->updatesJMenuItem);
        $this->subscriptionJMenuItem->setText_1('Subscription');
        $this->subscriptionJMenuItem->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10_1($this));
        $this->toolsJMenu->add_1($this->subscriptionJMenuItem);
        $this->modulesJMenuItem->setText_1('Module Manager');
        $this->modulesJMenuItem->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11_1($this));
        $this->toolsJMenu->add_1($this->modulesJMenuItem);
        $this->aboutJMenuItem->setText_1('About');
        $this->aboutJMenuItem->addActionListener_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12_1($this));
        $this->toolsJMenu->add_1($this->aboutJMenuItem);
        $this->mainJMenuBar->add_1($this->toolsJMenu);
        $this->setJMenuBar_1($this->mainJMenuBar);
        $layout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->getContentPane_0());
        $this->getContentPane_0()->setLayout_1($layout);
        $layout->setHorizontalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_5($this->gameRobotJTabbedPane, \javax\swing\GroupLayout::$Alignment->TRAILING, \javax\swing\GroupLayout::$DEFAULT_SIZE, 571, \java\lang\Short::$MAX_VALUE));
        $layout->setVerticalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_5($this->gameRobotJTabbedPane, \javax\swing\GroupLayout::$Alignment->TRAILING, \javax\swing\GroupLayout::$DEFAULT_SIZE, 359, \java\lang\Short::$MAX_VALUE));
        $this->pack_0();
    }
    public function subscriptionJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            \java\awt\Desktop::getDesktop_0()->browse_1($this->uri);
        } catch (\Throwable $jxN90642) {
            $jcN90642 = \JR::caught($jxN90642);
            if (($jcN90642 is \java\lang\Exception)) {
                $e = $jcN90642;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'subscriptionJMenuItemActionPerformed', $e);
            } else {
                throw $jxN90642;
            }
        }
    }
    public function updatesJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            \java\awt\Desktop::getDesktop_0()->browse_1($this->uri);
        } catch (\Throwable $jxN90854) {
            $jcN90854 = \JR::caught($jxN90854);
            if (($jcN90854 is \java\lang\Exception)) {
                $e = $jcN90854;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'updatesJMenuItemActionPerformed', $e);
            } else {
                throw $jxN90854;
            }
        }
    }
    public function aboutJMenuItemActionPerformed_1(dynamic $evt): void {
        $textJDialog = (new \org\allbinary\gui\dialog\BasicTextJDialog())->jinit_BasicTextJDialog_1('Copyright (c) 2002-2007 AllBinary');
        $textJDialog->setVisible_1(true);
        $textJDialog->setLocationRelativeTo_1($this);
    }
    public function modulesJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            (new \org\allbinary\input\automation\osgi\DesktopBundle())->jinit_DesktopBundle_0()->start_0();
        } catch (\Throwable $jxN91233) {
            $jcN91233 = \JR::caught($jxN91233);
            if (($jcN91233 is \java\lang\Exception)) {
                $e = $jcN91233;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'modulesJMenuItemActionPerformed', $e);
            } else {
                throw $jxN91233;
            }
        }
    }
    public function helpJMenuItemActionPerformed_1(dynamic $evt): void {
        \org\allbinary\logic\java\help\JavaHelpUtil::getInstance_0()->show_1($this->helpSet);
    }
    public function stopOnFocusJCheckBoxMenuItemActionPerformed_1(dynamic $evt): void {
    }
    public function optionsJMenuActionPerformed_1(dynamic $evt): void {
    }
    public function formWindowLostFocus_1(dynamic $evt): void {
        $this->logUtil->putF_3('Nothing', $this, 'focusLost');
    }
    public function formWindowGainedFocus_1(dynamic $evt): void {
        if ($this->stopOnFocusJCheckBoxMenuItem->isSelected_0()) {
            $this->logUtil->putF_3('Stopping', $this, 'focusGained');
            if (($this->runnableInterface !== null)) {
                $this->runnableInterface->setRunning_1(false);
            }
        }
    }
    public function formFocusLost_1(dynamic $evt): void {
    }
    public function formFocusGained_1(dynamic $evt): void {
    }
    public function inputAutomationModuleJListValueChanged_1(dynamic $evt): void {
        try {
            $gameAutomationRobotModuleNameString = $this->inputAutomationModuleJList->getSelectedValue_0();
            if (($gameAutomationRobotModuleNameString !== null)) {
                $this->inputAutomationModuleInterface = $this->inputAutomationModuleFactory->getInstance_1($gameAutomationRobotModuleNameString);
                $this->getAutomationModuleConfigurationJPanel_0()->removeAll_0();
                $layout = $this->getAutomationModuleConfigurationJPanel_0()->getLayout_0();
                $layout->setHorizontalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 395, \java\lang\Short::$MAX_VALUE)->addComponent_4($this->inputAutomationModuleInterface->getConfigurationJPanel_0(), \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE));
                $layout->setVerticalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 256, \java\lang\Short::$MAX_VALUE)->addComponent_4($this->inputAutomationModuleInterface->getConfigurationJPanel_0(), \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE));
                $this->gameRobotJTabbedPane->setEnabledAt_2(1, true);
                $this->logUtil->putF_3((('Setting Module: ' . \JR::s($gameAutomationRobotModuleNameString)) . ' and Configuration JPanel'), $this, 'gameAutomationRobotModuleJListValueChanged');
            } else {
                $this->logUtil->putF_3('Module name was null', $this, 'gameAutomationRobotModuleJListValueChanged');
                $this->gameRobotJTabbedPane->setEnabledAt_2(1, false);
            }
        } catch (\Throwable $jxN92077) {
            $jcN92077 = \JR::caught($jxN92077);
            if (($jcN92077 is \java\lang\Exception)) {
                $e = $jcN92077;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'gameAutomationRobotModuleJListValueChanged', $e);
            } else {
                throw $jxN92077;
            }
        }
    }
    public function stopJMenuItemActionPerformed_1(dynamic $evt): void {
        if (($this->runnableInterface !== null)) {
            $this->runnableInterface->setRunning_1(false);
        } else {
            $this->noModuleSelectedJDialog->setVisible_1(true);
            $this->noModuleSelectedJDialog->setLocationRelativeTo_1($this);
        }
    }
    public function startJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'startJMenuItemActionPerformed');
            if (($this->inputAutomationModuleInterface !== null)) {
                $this->runnableInterface = $this->inputAutomationModuleInterface->getInstance_0();
                if (($this->runnableInterface !== null)) {
                    $this->thread = (new \java\lang\Thread())->jinit_Thread_1($this->runnableInterface);
                    $this->thread->setPriority_1(\JR::i32(\java\lang\Thread::$MIN_PRIORITY + 1));
                    $this->thread->start_0();
                } else {
                    $this->logUtil->putF_3('Runnnable was null', $this, 'startJMenuItemActionPerformed');
                    $this->noModuleSelectedJDialog->setVisible_1(true);
                    $this->noModuleSelectedJDialog->setLocationRelativeTo_1($this);
                }
            } else {
                $this->logUtil->putF_3('InputAutomationModuleInterface was null', $this, 'startJMenuItemActionPerformed');
                $this->noModuleSelectedJDialog->setVisible_1(true);
                $this->noModuleSelectedJDialog->setLocationRelativeTo_1($this);
            }
        } catch (\Throwable $jxN93186) {
            $jcN93186 = \JR::caught($jxN93186);
            if (($jcN93186 is \java\lang\Exception)) {
                $e = $jcN93186;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'startJMenuItemActionPerformed', $e);
            } else {
                throw $jxN93186;
            }
        }
    }
    public static function getInstance_0(): dynamic {
        return self::$INPUTAUTOMATION_JFRAME;
    }
    public static function destroy_0(): void {
        self::$INPUTAUTOMATION_JFRAME->setVisible_1(false);
    }
    public static function create_1(dynamic $inputAutomationBundleActivatorListenerInterface): void {
        \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0();
        $appUrlGlobals = (new \org\allbinary\globals\AppUrlGlobals())->jinit_AppUrlGlobals_0();
        $appUrlGlobals->setWebappPath_1('G:/mnt/bc/mydev/work_automation/automation/run/');
        \org\allbinary\globals\URLGLOBALS::init_1($appUrlGlobals);
        \org\allbinary\logic\system\loader\WebappClassLoaderInfo::setLoader_1(\JR::getClass($appUrlGlobals)->getClassLoader_0());
        \java\awt\EventQueue::invokeLater_1((new \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_create_1())->jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1_1($inputAutomationBundleActivatorListenerInterface));
    }
    public static function main_1(dynamic $args): void {
        \org\allbinary\input\automation\InputAutomationJFrame::create_1(null);
    }
    public function getAutomationModuleConfigurationJPanel_0(): dynamic {
        return $this->automationModuleConfigurationJPanel;
    }
    public function setAutomationModuleConfigurationJPanel_1(dynamic $automationModuleConfigurationJPanel): void {
        $this->automationModuleConfigurationJPanel = $automationModuleConfigurationJPanel;
    }
    public function onAdd_1_InputAutomationRobotChangeEvent(dynamic $inputAutomationRobotChangeEvent): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'onAdd');
            \org\allbinary\input\automation\robot\InputRobotFactory::getInstance_0()->add_1($inputAutomationRobotChangeEvent->getInputAutomationRobotInterfaceWrapper_0()->getInputRobotInterface_0());
        } catch (\Throwable $jxN94471) {
            $jcN94471 = \JR::caught($jxN94471);
            if (($jcN94471 is \java\lang\Exception)) {
                $e = $jcN94471;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onAdd', $e);
            } else {
                throw $jxN94471;
            }
        }
    }
    public function onRemove_1_InputAutomationRobotChangeEvent(dynamic $inputAutomationRobotChangeEvent): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'onRemove');
            \org\allbinary\input\automation\robot\InputRobotFactory::getInstance_0()->add_1($inputAutomationRobotChangeEvent->getInputAutomationRobotInterfaceWrapper_0()->getInputRobotInterface_0());
        } catch (\Throwable $jxN94733) {
            $jcN94733 = \JR::caught($jxN94733);
            if (($jcN94733 is \java\lang\Exception)) {
                $e = $jcN94733;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onRemove', $e);
            } else {
                throw $jxN94733;
            }
        }
    }
    public function onAdd_1_InputAutomationConfigurationModuleChangeEvent(dynamic $inputAutomationConfigurationChangeEvent): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'onAdd');
            $this->inputAutomationModuleConfigurations->add_1($inputAutomationConfigurationChangeEvent->getInputAutomationModuleConfiguration_0());
            $this->init_0();
        } catch (\Throwable $jxN94995) {
            $jcN94995 = \JR::caught($jxN94995);
            if (($jcN94995 is \java\lang\Exception)) {
                $e = $jcN94995;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onAdd', $e);
            } else {
                throw $jxN94995;
            }
        }
    }
    public function onRemove_1_InputAutomationConfigurationModuleChangeEvent(dynamic $inputAutomationConfigurationChangeEvent): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'onRemove');
            $inputAutomationConfiguration = \org\allbinary\input\automation\configuration\InputAutomationConfigurationFactory::getInstance_0()->inputAutomationConfiguration;
            $inputAutomationModuleConfigurationList = $inputAutomationConfiguration->getInputAutomationModuleConfigurationList_0();
            if (($inputAutomationModuleConfigurationList === null)) {
                $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->putF_3(('inputAutomationModuleConfigurationList: ' . \JR::str($inputAutomationModuleConfigurationList)), $this, $commonStrings->INIT);
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_0());
            }
            $inputAutomationModuleConfigurations = (new \org\allbinary\input\automation\module\configuration\InputAutomationModuleConfigurations())->jinit_InputAutomationModuleConfigurations_1($inputAutomationConfiguration->getInputAutomationModuleConfigurationList_0());
            $inputAutomationModuleConfigurations->remove_1($inputAutomationConfigurationChangeEvent->getInputAutomationModuleConfiguration_0());
            $this->init_0();
        } catch (\Throwable $jxN95263) {
            $jcN95263 = \JR::caught($jxN95263);
            if (($jcN95263 is \java\lang\Exception)) {
                $e = $jcN95263;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onRemove', $e);
            } else {
                throw $jxN95263;
            }
        }
    }
    public function onAdd_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'InputAutomationRobotChangeEvent') || $a1 === null)) {
            $this->onAdd_1_InputAutomationRobotChangeEvent($a1); return;
        }
        if ((\JR::isA($a1, 'InputAutomationConfigurationModuleChangeEvent') || $a1 === null)) {
            $this->onAdd_1_InputAutomationConfigurationModuleChangeEvent($a1); return;
        }
        $this->onAdd_1_InputAutomationRobotChangeEvent($a1); return;
    }
    public function onRemove_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'InputAutomationRobotChangeEvent') || $a1 === null)) {
            $this->onRemove_1_InputAutomationRobotChangeEvent($a1); return;
        }
        if ((\JR::isA($a1, 'InputAutomationConfigurationModuleChangeEvent') || $a1 === null)) {
            $this->onRemove_1_InputAutomationConfigurationModuleChangeEvent($a1); return;
        }
        $this->onRemove_1_InputAutomationRobotChangeEvent($a1); return;
    }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 extends \java\lang\Object_ implements \java\awt\event\WindowFocusListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function windowGainedFocus_1(dynamic $evt): void {
            $this->jouter->formWindowGainedFocus_1($evt);
        }
        public function windowLostFocus_1(dynamic $evt): void {
            $this->jouter->formWindowLostFocus_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 extends \java\awt\event\FocusAdapter {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2_1(dynamic $jouter): this {
            $this->jinit_FocusAdapter_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2();
            $this->jouter = $jouter;
            return $this;
        }
        public function focusGained_1(dynamic $evt): void {
            $this->jouter->formFocusGained_1($evt);
        }
        public function focusLost_1(dynamic $evt): void {
            $this->jouter->formFocusLost_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 extends \java\lang\Object_ implements \javax\swing\event\ListSelectionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3();
            $this->jouter = $jouter;
            return $this;
        }
        public function valueChanged_1(dynamic $evt): void {
            $this->jouter->inputAutomationModuleJListValueChanged_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->startJMenuItemActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->stopJMenuItemActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->optionsJMenuActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->stopOnFocusJCheckBoxMenuItemActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->helpJMenuItemActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->updatesJMenuItemActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->subscriptionJMenuItemActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->modulesJMenuItemActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->aboutJMenuItemActionPerformed_1($evt);
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 extends \org\allbinary\thread\ARunnable {
    public dynamic $inputAutomationBundleActivatorListenerInterface = null;
    public static bool $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1) {
            return;
        }
        self::$jci_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 = true;
    }

    public function initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1(): this {
        return $this;
    }
        public function jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1_1(dynamic $inputAutomationBundleActivatorListenerInterface): this {
            $this->jinit_ARunnable_0();
            $this->initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1();
            $this->inputAutomationBundleActivatorListenerInterface = $inputAutomationBundleActivatorListenerInterface;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            try {
                $logUtil->putF_3('Running', $this, $commonStrings->RUN);
                \org\allbinary\input\automation\InputAutomationJFrame::$INPUTAUTOMATION_JFRAME = (new \org\allbinary\input\automation\InputAutomationJFrame())->jinit_InputAutomationJFrame_0();
                \org\allbinary\input\automation\robot\InputRobotFactory::getInstance_0()->addListener_1(\org\allbinary\input\automation\InputAutomationJFrame::getInstance_0());
                if (($this->inputAutomationBundleActivatorListenerInterface !== null)) {
                    $this->inputAutomationBundleActivatorListenerInterface->registerAsService_0();
                    $this->inputAutomationBundleActivatorListenerInterface->useServices_0();
                }
                \org\allbinary\input\automation\InputAutomationJFrame::$INPUTAUTOMATION_JFRAME->setVisible_1(true);
            } catch (\Throwable $jxN99023) {
                $jcN99023 = \JR::caught($jxN99023);
                if (($jcN99023 is \java\lang\Exception)) {
                    $e = $jcN99023;
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN99023;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationJFrame(): void {
    \org\allbinary\input\automation\InputAutomationJFrame::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12::jclinit();
    \org\allbinary\input\automation\InputAutomationJFrame_InputAutomationJFrame_Anon_create_1::jclinit();
}

