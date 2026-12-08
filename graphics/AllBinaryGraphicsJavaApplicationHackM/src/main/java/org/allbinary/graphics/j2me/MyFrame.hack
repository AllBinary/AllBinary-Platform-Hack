// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me;

class MyFrame extends \javax\swing\JFrame implements \org\allbinary\gui\dialog\FileJDialogListenerInterface, \org\allbinary\gui\dialog\HashMapJDialogListenerInterface, \java\awt\event\KeyListener {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $guiLog = null;
    public dynamic $xslHelper = null;
    public dynamic $JAVA_TEMPLATE = null;
    public dynamic $SAVEEXTENSION = null;
    public dynamic $JAVAEXTENSION = null;
    public dynamic $fileJDialog = null;
    public dynamic $rotateJDialog = null;
    public dynamic $animateJButton = null;
    public dynamic $autoDamageJMenuItem = null;
    public dynamic $autoExplodeJMenuItem = null;
    public dynamic $autoGrowJMenuItem = null;
    public dynamic $autoRotateGenerationJMenuItem = null;
    public dynamic $autoSheildMenuItem = null;
    public dynamic $autoShrinkJMenuItem = null;
    public dynamic $centerJMenuItem = null;
    public dynamic $copyJMenuItem1 = null;
    public dynamic $exitJMenuItem = null;
    public dynamic $explodeAllJMenuItem = null;
    public dynamic $exportJMenuItem1 = null;
    public dynamic $fileJMenu = null;
    public dynamic $frameJMenu = null;
    public dynamic $generateJMenu = null;
    public dynamic $insertAfterJMenuItem = null;
    public dynamic $insertBeforeJMenuItem = null;
    public dynamic $jButton1 = null;
    public dynamic $jButton2 = null;
    public dynamic $jButton3 = null;
    public dynamic $jButton4 = null;
    public dynamic $jButton41 = null;
    public dynamic $jButton5 = null;
    public dynamic $jMenu1 = null;
    public dynamic $jMenuItem1 = null;
    public dynamic $jPanel1 = null;
    public dynamic $jTabbedPane = null;
    public dynamic $jToolBar1 = null;
    public dynamic $mainJPanel = null;
    public dynamic $menuJMenuBar = null;
    public dynamic $newJMenuItem = null;
    public dynamic $nextFrameJMenuItem = null;
    public dynamic $objectJMenu = null;
    public dynamic $openJButton = null;
    public dynamic $openJMenuItem = null;
    public dynamic $playJButton = null;
    public dynamic $previousFrameJMenuItem = null;
    public dynamic $removeJMenuItem = null;
    public dynamic $saveAsJMenuItem = null;
    public dynamic $saveJButton = null;
    public dynamic $saveJMenuItem = null;
    public dynamic $statusJPanel = null;
    public dynamic $stopJjButton = null;
    public dynamic $viewJMenu = null;
    public dynamic $zoomInJMenuItem = null;
    public dynamic $zoomOutJMenuItem = null;
    public static bool $jci_MyFrame = false;
    public static int $MAXWORKAREAS = 10;
    public static int $numberOfWorkAreas = 0;
    public static dynamic $PATH = 'G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication';
    public static dynamic $SAVE_PATH = null;
    public static dynamic $TEMPLATE_EXPORT_PATH = null;
    public static dynamic $statusJLabel = null;

    public static function jclinit(): void {
        if (self::$jci_MyFrame) {
            return;
        }
        self::$jci_MyFrame = true;
        self::$SAVE_PATH = (\JR::s(self::$PATH) . '/save');
        self::$TEMPLATE_EXPORT_PATH = (\JR::s(self::$PATH) . '/templates/export');
    }

    public function initFields_MyFrame(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->guiLog = \org\allbinary\logic\communication\log\GuiLog::getInstance_0();
        $this->xslHelper = \org\allbinary\data\tree\dom\XslHelper::getInstance_0();
        $this->JAVA_TEMPLATE = 'svgExport.xsl';
        $this->SAVEEXTENSION = '.gxml';
        $this->JAVAEXTENSION = '.javax';
        return $this;
    }
    public function jinit_MyFrame_0(): this {
        $this->jinit_JFrame_0();
        $this->initFields_MyFrame();
        $this->initComponents_0();
        $this->setSize_1((new \java\awt\Dimension())->jinit_Dimension_2(550, 400));
        $this->mainJPanel->setSize_1((new \java\awt\Dimension())->jinit_Dimension_2(550, 400));
        $this->jTabbedPane->setSize_1((new \java\awt\Dimension())->jinit_Dimension_2(550, 400));
        $this->fileJDialog = (new \org\allbinary\gui\dialog\FileJDialog())->jinit_FileJDialog_0();
        $this->fileJDialog->addFinishedListener_1($this);
        $this->rotateJDialog = (new \org\allbinary\graphics\j2me\dialog\RotateJDialog())->jinit_RotateJDialog_2($this, false);
        return $this;
    }
    public function initComponents_0(): void {
        $this->jToolBar1 = (new \javax\swing\JToolBar())->jinit_JToolBar_0();
        $this->jButton2 = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->saveJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jButton1 = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->openJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jButton3 = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jButton4 = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jButton41 = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jButton5 = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->animateJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->playJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->stopJjButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jPanel1 = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->mainJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->jTabbedPane = (new \javax\swing\JTabbedPane())->jinit_JTabbedPane_0();
        $this->statusJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        self::$statusJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->menuJMenuBar = (new \javax\swing\JMenuBar())->jinit_JMenuBar_0();
        $this->fileJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->newJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->openJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->saveJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->saveAsJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->exportJMenuItem1 = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->exitJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->viewJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->zoomInJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->zoomOutJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->objectJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->explodeAllJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->frameJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->previousFrameJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->nextFrameJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->removeJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->copyJMenuItem1 = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->insertAfterJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->insertBeforeJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->generateJMenu = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->centerJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->autoDamageJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->autoExplodeJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->autoGrowJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->jMenuItem1 = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->autoRotateGenerationJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->autoSheildMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->autoShrinkJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->jMenu1 = (new \javax\swing\JMenu())->jinit_JMenu_0();
        $this->addWindowListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_1())->jinit_MyFrame_MyFrame_Anon_initComponents_1_1($this));
        $this->jButton2->setText_1('New');
        $this->jButton2->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_2())->jinit_MyFrame_MyFrame_Anon_initComponents_2_1($this));
        $this->jToolBar1->add_1($this->jButton2);
        $this->saveJButton->setText_1('Save');
        $this->saveJButton->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_3())->jinit_MyFrame_MyFrame_Anon_initComponents_3_1($this));
        $this->jToolBar1->add_1($this->saveJButton);
        $this->jButton1->setText_1('Export');
        $this->jButton1->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_4())->jinit_MyFrame_MyFrame_Anon_initComponents_4_1($this));
        $this->jToolBar1->add_1($this->jButton1);
        $this->openJButton->setText_1('Open');
        $this->openJButton->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_5())->jinit_MyFrame_MyFrame_Anon_initComponents_5_1($this));
        $this->jToolBar1->add_1($this->openJButton);
        $this->jButton3->setText_1('Copy');
        $this->jToolBar1->add_1($this->jButton3);
        $this->jButton4->setText_1('Insert Before');
        $this->jToolBar1->add_1($this->jButton4);
        $this->jButton41->setText_1('Insert After');
        $this->jToolBar1->add_1($this->jButton41);
        $this->jButton5->setText_1('Delete');
        $this->jToolBar1->add_1($this->jButton5);
        $this->animateJButton->setText_1('AnimateEdit');
        $this->jToolBar1->add_1($this->animateJButton);
        $this->playJButton->setText_1('Play');
        $this->playJButton->addMouseListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_6())->jinit_MyFrame_MyFrame_Anon_initComponents_6_1($this));
        $this->jToolBar1->add_1($this->playJButton);
        $this->stopJjButton->setText_1('Stop');
        $this->stopJjButton->addMouseListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_7())->jinit_MyFrame_MyFrame_Anon_initComponents_7_1($this));
        $this->jToolBar1->add_1($this->stopJjButton);
        $this->getContentPane_0()->add_2($this->jToolBar1, \java\awt\BorderLayout::$NORTH);
        $this->jPanel1->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        $this->mainJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        $this->jTabbedPane->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(550, 400));
        $this->jTabbedPane->addChangeListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_8())->jinit_MyFrame_MyFrame_Anon_initComponents_8_1($this));
        $this->mainJPanel->add_1($this->jTabbedPane);
        $this->jPanel1->add_1($this->mainJPanel);
        $this->getContentPane_0()->add_2($this->jPanel1, \java\awt\BorderLayout::$CENTER);
        $this->statusJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        self::$statusJLabel->setText_1('Status Bar');
        $this->statusJPanel->add_1(self::$statusJLabel);
        $this->getContentPane_0()->add_2($this->statusJPanel, \java\awt\BorderLayout::$SOUTH);
        $this->fileJMenu->setText_1('File');
        $this->fileJMenu->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_9())->jinit_MyFrame_MyFrame_Anon_initComponents_9_1($this));
        $this->newJMenuItem->setText_1('New');
        $this->newJMenuItem->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_10())->jinit_MyFrame_MyFrame_Anon_initComponents_10_1($this));
        $this->fileJMenu->add_1($this->newJMenuItem);
        $this->openJMenuItem->setText_1('Open');
        $this->openJMenuItem->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_11())->jinit_MyFrame_MyFrame_Anon_initComponents_11_1($this));
        $this->fileJMenu->add_1($this->openJMenuItem);
        $this->saveJMenuItem->setText_1('Save');
        $this->saveJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_12())->jinit_MyFrame_MyFrame_Anon_initComponents_12_1($this));
        $this->fileJMenu->add_1($this->saveJMenuItem);
        $this->saveAsJMenuItem->setText_1('SaveAs');
        $this->fileJMenu->add_1($this->saveAsJMenuItem);
        $this->exportJMenuItem1->setText_1('Export');
        $this->exportJMenuItem1->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_13())->jinit_MyFrame_MyFrame_Anon_initComponents_13_1($this));
        $this->fileJMenu->add_1($this->exportJMenuItem1);
        $this->exitJMenuItem->setText_1('Exit');
        $this->exitJMenuItem->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_14())->jinit_MyFrame_MyFrame_Anon_initComponents_14_1($this));
        $this->fileJMenu->add_1($this->exitJMenuItem);
        $this->menuJMenuBar->add_1($this->fileJMenu);
        $this->viewJMenu->setText_1('View');
        $this->zoomInJMenuItem->setText_1('Zoom In');
        $this->zoomInJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_15())->jinit_MyFrame_MyFrame_Anon_initComponents_15_1($this));
        $this->viewJMenu->add_1($this->zoomInJMenuItem);
        $this->zoomOutJMenuItem->setText_1('Zoom Out');
        $this->zoomOutJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_16())->jinit_MyFrame_MyFrame_Anon_initComponents_16_1($this));
        $this->viewJMenu->add_1($this->zoomOutJMenuItem);
        $this->menuJMenuBar->add_1($this->viewJMenu);
        $this->objectJMenu->setText_1('Objects');
        $this->explodeAllJMenuItem->setText_1('Explode All');
        $this->explodeAllJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_17())->jinit_MyFrame_MyFrame_Anon_initComponents_17_1($this));
        $this->objectJMenu->add_1($this->explodeAllJMenuItem);
        $this->menuJMenuBar->add_1($this->objectJMenu);
        $this->frameJMenu->setText_1('Frame');
        $this->frameJMenu->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_18())->jinit_MyFrame_MyFrame_Anon_initComponents_18_1($this));
        $this->previousFrameJMenuItem->setText_1('Previous');
        $this->frameJMenu->add_1($this->previousFrameJMenuItem);
        $this->nextFrameJMenuItem->setText_1(\org\allbinary\string\CommonLabels::getInstance_0()->NEXT);
        $this->frameJMenu->add_1($this->nextFrameJMenuItem);
        $this->removeJMenuItem->setText_1('Remove');
        $this->frameJMenu->add_1($this->removeJMenuItem);
        $this->copyJMenuItem1->setText_1('Copy');
        $this->frameJMenu->add_1($this->copyJMenuItem1);
        $this->insertAfterJMenuItem->setText_1('Ins After');
        $this->frameJMenu->add_1($this->insertAfterJMenuItem);
        $this->insertBeforeJMenuItem->setText_1('Ins Before');
        $this->frameJMenu->add_1($this->insertBeforeJMenuItem);
        $this->menuJMenuBar->add_1($this->frameJMenu);
        $this->generateJMenu->setText_1('Generate');
        $this->centerJMenuItem->setText_1('Center');
        $this->centerJMenuItem->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_19())->jinit_MyFrame_MyFrame_Anon_initComponents_19_1($this));
        $this->generateJMenu->add_1($this->centerJMenuItem);
        $this->autoDamageJMenuItem->setText_1('Damage');
        $this->generateJMenu->add_1($this->autoDamageJMenuItem);
        $this->autoExplodeJMenuItem->setText_1('Explode');
        $this->autoExplodeJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_20())->jinit_MyFrame_MyFrame_Anon_initComponents_20_1($this));
        $this->generateJMenu->add_1($this->autoExplodeJMenuItem);
        $this->autoGrowJMenuItem->setText_1('Grow');
        $this->generateJMenu->add_1($this->autoGrowJMenuItem);
        $this->jMenuItem1->setText_1('Mirror');
        $this->jMenuItem1->addActionListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_21())->jinit_MyFrame_MyFrame_Anon_initComponents_21_1($this));
        $this->generateJMenu->add_1($this->jMenuItem1);
        $this->autoRotateGenerationJMenuItem->setText_1('Rotate');
        $this->autoRotateGenerationJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_22())->jinit_MyFrame_MyFrame_Anon_initComponents_22_1($this));
        $this->generateJMenu->add_1($this->autoRotateGenerationJMenuItem);
        $this->autoSheildMenuItem->setText_1('Shield');
        $this->generateJMenu->add_1($this->autoSheildMenuItem);
        $this->autoShrinkJMenuItem->setText_1('Shrink');
        $this->generateJMenu->add_1($this->autoShrinkJMenuItem);
        $this->menuJMenuBar->add_1($this->generateJMenu);
        $this->jMenu1->setText_1('Help');
        $this->menuJMenuBar->add_1($this->jMenu1);
        $this->setJMenuBar_1($this->menuJMenuBar);
        $this->pack_0();
    }
    public function explodeAllJMenuItemMousePressed_1(dynamic $evt): void {
        try {
            \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEvent())->jinit_MyCanvasEvent_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventSource())->jinit_MyCanvasEventSource_2(\org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::$EXPLODE, null)));
        } catch (\Throwable $jxN88293) {
            $jcN88293 = \JR::caught($jxN88293);
            if (($jcN88293 is \java\lang\Exception)) {
                $e = $jcN88293;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'explodeAllJMenuItemMousePressed', $e);
            } else {
                throw $jxN88293;
            }
        }
    }
    public function autoExplodeJMenuItemMousePressed_1(dynamic $evt): void {
        try {
            \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEvent())->jinit_MyCanvasEvent_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventSource())->jinit_MyCanvasEventSource_2(\org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::$AUTOEXPLODE, null)));
        } catch (\Throwable $jxN88547) {
            $jcN88547 = \JR::caught($jxN88547);
            if (($jcN88547 is \java\lang\Exception)) {
                $e = $jcN88547;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'autoExplodeJMenuItemMousePressed', $e);
            } else {
                throw $jxN88547;
            }
        }
    }
    public function stopJjButtonMousePressed_1(dynamic $evt): void {
        $this->getSelectedWorkArea_0()->stop_0();
    }
    public function playJButtonMousePressed_1(dynamic $evt): void {
        $this->getSelectedWorkArea_0()->play_0();
    }
    public function autoRotateGenerationJMenuItemMousePressed_1(dynamic $evt): void {
        $this->rotateJDialog->setVisible_1(true);
    }
    public function zoomOutJMenuItemMousePressed_1(dynamic $evt): void {
        $this->getSelectedWorkArea_0()->changeZoom_1(-1);
    }
    public function zoomInJMenuItemMousePressed_1(dynamic $evt): void {
        $this->getSelectedWorkArea_0()->changeZoom_1(1);
    }
    public function openJMenuItemActionPerformed_1(dynamic $evt): void {
        $this->openGraphics_0();
    }
    public function exportJMenuItem1ActionPerformed_1(dynamic $evt): void {
        $this->export_0();
    }
    public function saveJMenuItemMousePressed_1(dynamic $evt): void {
        $this->save_0();
    }
    public function jTabbedPaneStateChanged_1(dynamic $evt): void {
        $this->updateSelectedWorkArea_0();
    }
    public function frameJMenuActionPerformed_1(dynamic $evt): void {
    }
    public function exitJMenuItemActionPerformed_1(dynamic $evt): void {
        \java\lang\System::exit_1(0);
    }
    public function newJMenuItemActionPerformed_1(dynamic $evt): void {
        $this->newGraphics_0();
    }
    public function fileJMenuActionPerformed_1(dynamic $evt): void {
    }
    public function exitForm_1(dynamic $evt): void {
        \java\lang\System::exit_1(0);
    }
    public function openJButtonActionPerformed_1(dynamic $evt): void {
        $this->openGraphics_0();
    }
    public function jButton2ActionPerformed_1(dynamic $evt): void {
        $this->newGraphics_0();
    }
    public function centerJMenuItemActionPerformed_1(dynamic $evt): void {
        try {
            \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEvent())->jinit_MyCanvasEvent_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventSource())->jinit_MyCanvasEventSource_2(\org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::$CENTER, null)));
        } catch (\Throwable $jxN90131) {
            $jcN90131 = \JR::caught($jxN90131);
            if (($jcN90131 is \java\lang\Exception)) {
                $e = $jcN90131;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'centerJMenuItemActionPerformed', $e);
            } else {
                throw $jxN90131;
            }
        }
    }
    public function saveJButtonActionPerformed_1(dynamic $evt): void {
        $this->save_0();
    }
    public function jButton1ActionPerformed_1(dynamic $evt): void {
        $this->export_0();
    }
    public function jMenuItem1ActionPerformed_1(dynamic $evt): void {
        try {
            $this->getSelectedWorkArea_0()->autoMirror_0();
        } catch (\Throwable $jxN90509) {
            $jcN90509 = \JR::caught($jxN90509);
            if (($jcN90509 is \java\lang\Exception)) {
                $e = $jcN90509;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'centerJMenuItemActionPerformed', $e);
            } else {
                throw $jxN90509;
            }
        }
    }
    public function onFiles_1(dynamic $files): void {
        try {
            $this->logUtil->putF_3(('Reading: ' . \JR::str($files)), $this, 'onFiles');
            $index = 0;
            for (; ($index < \JR::alen($files)); $index = \JR::i32($index + 1)) {
                $document = \org\allbinary\dom\DomHelper::getInstance_0()->createDocument_1($files->a[$index]);
                $workAreaJPanel = (new \org\allbinary\graphics\j2me\workarea\WorkAreaJPanel())->jinit_WorkAreaJPanel_2((new \org\allbinary\graphics\j2me\workarea\WorkAreaDom())->jinit_WorkAreaDom_1($document), $this->getSize_0());
                $workAreaJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 1));
                $this->add_1($workAreaJPanel);
            }
            $this->fileJDialog->setVisible_1(false);
        } catch (\Throwable $jxN90688) {
            $jcN90688 = \JR::caught($jxN90688);
            if (($jcN90688 is \java\lang\Exception)) {
                $e = $jcN90688;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onFiles', $e);
            } else {
                throw $jxN90688;
            }
        }
    }
    public function newGraphics_0(): void {
        try {
            $newName = ('graphic' . (self::$numberOfWorkAreas));
            $dim = $this->getSize_0();
            $newDialog = (new \org\allbinary\graphics\j2me\dialog\NewWorkAreaJDialog())->jinit_NewWorkAreaJDialog_4($this, false, $dim, $newName);
        } catch (\Throwable $jxN91241) {
            $jcN91241 = \JR::caught($jxN91241);
            if (($jcN91241 is \java\lang\Exception)) {
                $e = $jcN91241;
            if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$MENUEVENT)) {
                $this->guiLog->put_4($this->commonStrings->EXCEPTION, $this, 'newJMenuItemActionPerformed', $e);
            }
            } else {
                throw $jxN91241;
            }
        }
    }
    public function openGraphics_0(): void {
        try {
            $this->logUtil->putF_3('Starting', $this, 'openImageJMenuItemActionPerformed');
            $this->fileJDialog->setVisible_1(true);
        } catch (\Throwable $jxN91570) {
            $jcN91570 = \JR::caught($jxN91570);
            if (($jcN91570 is \java\lang\Exception)) {
                $e = $jcN91570;
            if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$MENUEVENT)) {
                $this->guiLog->put_4($this->commonStrings->EXCEPTION, $this, 'open', $e);
            }
            } else {
                throw $jxN91570;
            }
        }
    }
    public function export_0(): void {
        try {
            $workAreaJPanel = $this->jTabbedPane->getSelectedComponent_0();
            $file = (new \java\io\File())->jinit_File_1((((\JR::s(self::$SAVE_PATH) . '/') . \JR::s($workAreaJPanel->getName_0())) . \JR::s($this->JAVAEXTENSION)));
            $document = $workAreaJPanel->toDocument_0();
            $this->logUtil->putF_3(('Export: ' . \JR::s(\org\allbinary\dom\DomHelper::getInstance_0()->toString_1($document))), $this, 'exportJMenuItem1ActionPerformed');
            $this->xslHelper->export_3($file, ((\JR::s(self::$TEMPLATE_EXPORT_PATH) . '/') . \JR::s($this->JAVA_TEMPLATE)), $document);
        } catch (\Throwable $jxN91811) {
            $jcN91811 = \JR::caught($jxN91811);
            if (($jcN91811 is \java\lang\Exception)) {
                $e = $jcN91811;
            if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$MENUEVENT)) {
                $this->guiLog->put_4($this->commonStrings->EXCEPTION, $this, 'export', $e);
            }
            } else {
                throw $jxN91811;
            }
        }
    }
    public function save_0(): void {
        try {
            $workAreaJPanel = $this->jTabbedPane->getSelectedComponent_0();
            \org\allbinary\dom\DomHelper::getInstance_0()->save_2((new \java\io\File())->jinit_File_1((((\JR::s(self::$SAVE_PATH) . '/') . \JR::s($workAreaJPanel->getName_0())) . \JR::s($this->SAVEEXTENSION))), $workAreaJPanel->toDocument_0());
        } catch (\Throwable $jxN92345) {
            $jcN92345 = \JR::caught($jxN92345);
            if (($jcN92345 is \java\lang\Exception)) {
                $e = $jcN92345;
            if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$MENUEVENT)) {
                $this->guiLog->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->SAVE, $e);
            }
            } else {
                throw $jxN92345;
            }
        }
    }
    public function onHashMap_1(dynamic $hashMap): void {
        $angleIncrementInteger = $hashMap->get_1(\java\lang\Integer::valueOf_1(0));
        $totalRotationInteger = $hashMap->get_1(\java\lang\Integer::valueOf_1(1));
        $this->getSelectedWorkArea_0()->autoRotate_2(\JN::intValue_0($angleIncrementInteger), \JN::intValue_0($totalRotationInteger));
    }
    public function getSelectedWorkArea_0(): dynamic {
        return $this->jTabbedPane->getSelectedComponent_0();
    }
    public function updateSelectedWorkArea_0(): void {
        $numberOfTabs = $this->jTabbedPane->getTabCount_0();
        $index = 0;
        for (; ($index < $numberOfTabs); $index = \JR::i32($index + 1)) {
            $workAreaJPanel = $this->jTabbedPane->getComponentAt_1($index);
            $workAreaJPanel->deselect_0();
        }
        $workAreaJPanel = $this->jTabbedPane->getSelectedComponent_0();
        if (($workAreaJPanel !== null)) {
            $workAreaJPanel->select_0();
        }
    }
    public function add_1(dynamic $newCanvasInterface): void {
        try {
            self::$numberOfWorkAreas = \JR::i32(self::$numberOfWorkAreas + 1);
            if ((self::$numberOfWorkAreas == self::$MAXWORKAREAS)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_0());
            }
            $this->jTabbedPane->addTab_2($newCanvasInterface->getName_0(), $newCanvasInterface);
            $this->jTabbedPane->setSelectedComponent_1($newCanvasInterface);
            $animationThread = (new \java\lang\Thread())->jinit_Thread_1($newCanvasInterface);
            $animationThread->start_0();
            $this->updateSelectedWorkArea_0();
        } catch (\Throwable $jxN93390) {
            $jcN93390 = \JR::caught($jxN93390);
            if (($jcN93390 is \java\lang\Exception)) {
                $e = $jcN93390;
            if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$GRAPHICSCREATION)) {
                $this->guiLog->put_4($this->commonStrings->EXCEPTION, $this, 'addNewCanvas', $e);
            }
            } else {
                throw $jxN93390;
            }
        }
    }
    public function keyPressed_1(dynamic $keyEvent): void {
        $this->getSelectedWorkArea_0()->keyPressed_1($keyEvent);
    }
    public function keyReleased_1(dynamic $keyEvent): void {
    }
    public function keyTyped_1(dynamic $keyEvent): void {
    }
    public static function main_1(dynamic $args): void {
        try {
            \org\allbinary\math\AngleFactory::getInstance_0();
            \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->init_0();
            (new \org\allbinary\graphics\j2me\MyFrame())->jinit_MyFrame_0()->show_0();
        } catch (\Throwable $jxN94047) {
            $jcN94047 = \JR::caught($jxN94047);
            if (($jcN94047 is \java\lang\Exception)) {
                $e = $jcN94047;
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $logUtil->put_4(\org\allbinary\string\CommonStrings::getInstance_0()->EXCEPTION, null, 'main', $e);
            } else {
                throw $jxN94047;
            }
        }
    }
}

class MyFrame_MyFrame_Anon_initComponents_1 extends \java\awt\event\WindowAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_1) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_1 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_WindowAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function windowClosing_1(dynamic $evt): void {
            $this->jouter->exitForm_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_2 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_2 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_2) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_2 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_2(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_2_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_2();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->jButton2ActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_3 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_3 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_3) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_3 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_3(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_3_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_3();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->saveJButtonActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_4 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_4 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_4) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_4 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_4(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_4_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_4();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->jButton1ActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_5 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_5 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_5) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_5 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_5(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_5_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_5();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->openJButtonActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_6 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_6 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_6) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_6 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_6(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_6_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_6();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->playJButtonMousePressed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_7 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_7 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_7) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_7 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_7(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_7_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_7();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->stopJjButtonMousePressed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_8 extends \java\lang\Object_ implements \javax\swing\event\ChangeListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_8 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_8) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_8 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_8(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_8_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_8();
            $this->jouter = $jouter;
            return $this;
        }
        public function stateChanged_1(dynamic $evt): void {
            $this->jouter->jTabbedPaneStateChanged_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_9 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_9 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_9) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_9 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_9(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_9_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_9();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->fileJMenuActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_10 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_10 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_10) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_10 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_10(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_10_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_10();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->newJMenuItemActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_11 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_11 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_11) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_11 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_11(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_11_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_11();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->openJMenuItemActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_12 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_12 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_12) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_12 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_12(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_12_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_12();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->saveJMenuItemMousePressed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_13 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_13 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_13) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_13 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_13(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_13_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_13();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->exportJMenuItem1ActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_14 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_14 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_14) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_14 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_14(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_14_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_14();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->exitJMenuItemActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_15 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_15 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_15) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_15 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_15(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_15_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_15();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->zoomInJMenuItemMousePressed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_16 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_16 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_16) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_16 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_16(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_16_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_16();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->zoomOutJMenuItemMousePressed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_17 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_17 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_17) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_17 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_17(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_17_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_17();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->explodeAllJMenuItemMousePressed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_18 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_18 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_18) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_18 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_18(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_18_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_18();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->frameJMenuActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_19 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_19 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_19) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_19 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_19(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_19_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_19();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->centerJMenuItemActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_20 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_20 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_20) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_20 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_20(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_20_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_20();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->autoExplodeJMenuItemMousePressed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_21 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_21 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_21) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_21 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_21(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_21_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_21();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->jMenuItem1ActionPerformed_1($evt);
        }
}

class MyFrame_MyFrame_Anon_initComponents_22 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_MyFrame_MyFrame_Anon_initComponents_22 = false;

    public static function jclinit(): void {
        if (self::$jci_MyFrame_MyFrame_Anon_initComponents_22) {
            return;
        }
        self::$jci_MyFrame_MyFrame_Anon_initComponents_22 = true;
    }

    public function initFields_MyFrame_MyFrame_Anon_initComponents_22(): this {
        return $this;
    }
        public function jinit_MyFrame_MyFrame_Anon_initComponents_22_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_MyFrame_MyFrame_Anon_initComponents_22();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->autoRotateGenerationJMenuItemMousePressed_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_MyFrame(): void {
    \org\allbinary\graphics\j2me\MyFrame::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_1::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_2::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_3::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_4::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_5::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_6::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_7::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_8::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_9::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_10::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_11::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_12::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_13::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_14::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_15::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_16::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_17::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_18::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_19::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_20::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_21::jclinit();
    \org\allbinary\graphics\j2me\MyFrame_MyFrame_Anon_initComponents_22::jclinit();
}

