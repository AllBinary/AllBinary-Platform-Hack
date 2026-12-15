// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea;

class WorkAreaJTreeJPanel extends \javax\swing\JPanel {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $rootTreeNode = null;
    public dynamic $workAreaJTree = null;
    public dynamic $highlightedBasicArrayList = null;
    public dynamic $copyJMenuItem = null;
    public dynamic $deleteJMenuItem = null;
    public dynamic $itemJPopupMenu = null;
    public dynamic $itemJScrollPane1 = null;
    public dynamic $rotateJMenuItem = null;
    public dynamic $workAreaPropertiesJPanel = null;
    public static bool $jci_WorkAreaJTreeJPanel = false;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJTreeJPanel) {
            return;
        }
        self::$jci_WorkAreaJTreeJPanel = true;
    }

    public function initFields_WorkAreaJTreeJPanel(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_WorkAreaJTreeJPanel_1(dynamic $workAreaName): this {
        $this->jinit_JPanel_0();
        $this->initFields_WorkAreaJTreeJPanel();
        $this->initComponents_0();
        $this->rootTreeNode = (new \javax\swing\tree\DefaultMutableTreeNode())->jinit_DefaultMutableTreeNode_1($workAreaName);
        $this->workAreaPropertiesJPanel->removeAll_0();
        $this->updateTree_0();
        $this->highlightedBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function add_1(dynamic $treeNode): void {
        $this->rootTreeNode->add_1($treeNode);
    }
    public function updateTree_0(): void {
        $this->workAreaJTree = (new \javax\swing\JTree())->jinit_JTree_1($this->rootTreeNode);
        $this->workAreaJTree->addMouseListener_1((new \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1())->jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1($this));
        $this->workAreaPropertiesJPanel->removeAll_0();
        $this->workAreaPropertiesJPanel->add_1($this->workAreaJTree);
    }
    public function getNode_1_TreePathA(dynamic $treePathArray): dynamic {
        $basicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        if (($treePathArray !== null)) {
            $index = 0;
            for (; ($index < \JR::alen($treePathArray)); $index = \JR::i32($index + 1)) {
                $basicArrayList->add_1($this->getNode_1($treePathArray->a[$index]));
            }
        }
        return $basicArrayList;
    }
    public function getNode_1_TreePath(dynamic $treePath): dynamic {
        if (($treePath !== null)) {
            $obj = $treePath->getPath_0();
            if (($obj !== null)) {
                $node = $obj->a[\JR::i32(\JR::alen($obj) - 1)];
                return $node;
            }
        }
        return null;
    }
    public function deselectAll_0(): void {
        $size = $this->highlightedBasicArrayList->size_0();
        $this->logUtil->putF_3(('size: ' . ($size)), $this, 'deselectAll');
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $node = $this->highlightedBasicArrayList->get_1($index);
            \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEvent())->jinit_MyGraphicItemEvent_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventSource())->jinit_MyGraphicItemEventSource_2(\org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::$DESELECT, $node)));
        }
        $this->highlightedBasicArrayList->clear_0();
    }
    public function selectGraphicItem_1(dynamic $node): void {
        $this->highlightedBasicArrayList->add_1($node);
        \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEvent())->jinit_MyGraphicItemEvent_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventSource())->jinit_MyGraphicItemEventSource_2(\org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::$SELECT, $node)));
    }
    public function removeGraphicItem_1(dynamic $node): void {
        \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEvent())->jinit_MyGraphicItemEvent_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventSource())->jinit_MyGraphicItemEventSource_2(\org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::$DELETE, $node)));
    }
    public function removeCanvas_1(dynamic $node): void {
        \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEvent())->jinit_MyCanvasEvent_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventSource())->jinit_MyCanvasEventSource_2(\org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::$DELETE, $node)));
    }
    public function remove_1(dynamic $treePath): void {
        $node = $this->getNode_1($treePath);
        if (($node !== null)) {
            if (($node->getUserObject_0() is \org\allbinary\graphics\j2me\workarea\canvas\CanvasTreeLabel)) {
                $this->removeCanvas_1($node);
            } else {
                $this->removeGraphicItem_1($node);
            }
        }
        $parent = $node->getParent_0();
        $parent->remove_1($node);
    }
    public function copy_0(): void {
        $treePath = $this->workAreaJTree->getSelectionPath_0();
        $this->copy_1($treePath);
        $this->updateTree_0();
        $this->expand_0();
        $this->repaint_0();
    }
    public function copy_1(dynamic $treePath): void {
        $node = $this->getNode_1($treePath);
        if (($node !== null)) {
            if (($node->getUserObject_0() is \org\allbinary\graphics\j2me\workarea\canvas\CanvasTreeLabel)) {
                \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEvent())->jinit_MyCanvasEvent_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventSource())->jinit_MyCanvasEventSource_2(\org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::$DUPLICATE, $node)));
            } else {
                \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEvent())->jinit_MyGraphicItemEvent_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventSource())->jinit_MyGraphicItemEventSource_2(\org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::$DUPLICATE, $node)));
            }
        }
    }
    public function rotate_2(dynamic $treePath, num $angle): void {
        $node = $this->getNode_1($treePath);
        if (($node !== null)) {
            if (($node->getUserObject_0() is \org\allbinary\graphics\j2me\workarea\canvas\CanvasTreeLabel)) {
                \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEvent())->jinit_MyCanvasEvent_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventSource())->jinit_MyCanvasEventSource_3(\org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::$ROTATE, $angle, $node)));
            } else {
                \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEvent())->jinit_MyGraphicItemEvent_1((new \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventSource())->jinit_MyGraphicItemEventSource_3(\org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::$ROTATE, $angle, $node)));
            }
        }
    }
    public function getRootTreeNode_0(): dynamic {
        return $this->rootTreeNode;
    }
    public function expand_0(): void {
        $this->workAreaJTree->expandRow_1(0);
        $this->workAreaJTree->expandRow_1(1);
    }
    public function expand_1(dynamic $treePath): void {
        $this->workAreaJTree->expandPath_1($treePath);
    }
    public function initComponents_0(): void {
        $this->itemJPopupMenu = (new \javax\swing\JPopupMenu())->jinit_JPopupMenu_0();
        $this->deleteJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->copyJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->rotateJMenuItem = (new \javax\swing\JMenuItem())->jinit_JMenuItem_0();
        $this->itemJScrollPane1 = (new \javax\swing\JScrollPane())->jinit_JScrollPane_0();
        $this->workAreaPropertiesJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->itemJPopupMenu->addPopupMenuListener_1((new \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1())->jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1($this));
        $this->deleteJMenuItem->setText_1('Delete');
        $this->deleteJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2())->jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1($this));
        $this->itemJPopupMenu->add_1($this->deleteJMenuItem);
        $this->copyJMenuItem->setText_1('Copy');
        $this->copyJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3())->jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1($this));
        $this->itemJPopupMenu->add_1($this->copyJMenuItem);
        $this->rotateJMenuItem->setText_1('Rotate 45*');
        $this->rotateJMenuItem->addMouseListener_1((new \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4())->jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1($this));
        $this->itemJPopupMenu->add_1($this->rotateJMenuItem);
        $this->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 1));
        $this->workAreaPropertiesJPanel->addMouseListener_1((new \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5())->jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1($this));
        $this->workAreaPropertiesJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        $this->itemJScrollPane1->setViewportView_1($this->workAreaPropertiesJPanel);
        $this->add_1($this->itemJScrollPane1);
    }
    public function rotateJMenuItemMousePressed_1(dynamic $evt): void {
        try {
            $treePath = $this->workAreaJTree->getSelectionPath_0();
            $this->rotate_2($treePath, 45);
            $this->updateTree_0();
            $this->expand_0();
            $this->repaint_0();
        } catch (\Throwable $jxN77266) {
            $jcN77266 = \JR::caught($jxN77266);
            if (($jcN77266 is \java\lang\Exception)) {
                $e = $jcN77266;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'rotateJMenuItemMousePressed', $e);
            } else {
                throw $jxN77266;
            }
        }
    }
    public function workAreaJTreeMousePressed_1(dynamic $evt): void {
        try {
            $selectedTreePathArray = $this->workAreaJTree->getSelectionPaths_0();
            $list = $this->getNode_1($selectedTreePathArray);
            if (($list->size_0() > 0)) {
                if ((\JR::same((\JR::bitop('BINARY_AND', $evt->getModifiers_0(), $evt->BUTTON3_MASK)), $evt->BUTTON3_MASK))) {
                    $index = 0;
                    for (; ($index < \JR::alen($selectedTreePathArray)); $index = \JR::i32($index + 1)) {
                        $defaultMutableTreeNode = $list->get_1($index);
                        if (($defaultMutableTreeNode->getUserObject_0() is \org\allbinary\graphics\j2me\workarea\canvas\CanvasTreeLabel)) {
                            $this->itemJPopupMenu->show_3($this, $evt->getX_0(), $evt->getY_0());
                        } else {
                            $this->itemJPopupMenu->show_3($this, $evt->getX_0(), $evt->getY_0());
                        }
                    }
                }
                if ((\JR::same((\JR::bitop('BINARY_AND', $evt->getModifiers_0(), $evt->BUTTON1_MASK)), $evt->BUTTON1_MASK))) {
                    $this->deselectAll_0();
                    $index = 0;
                    for (; ($index < \JR::alen($selectedTreePathArray)); $index = \JR::i32($index + 1)) {
                        $defaultMutableTreeNode = $list->get_1($index);
                        if (($defaultMutableTreeNode->getUserObject_0() is \org\allbinary\graphics\j2me\workarea\canvas\CanvasTreeLabel)) {
                            \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::fire_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEvent())->jinit_MyCanvasEvent_1((new \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventSource())->jinit_MyCanvasEventSource_2(\org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::$SELECT, $defaultMutableTreeNode)));
                        } else {
                            $this->selectGraphicItem_1($defaultMutableTreeNode);
                        }
                    }
                }
            }
        } catch (\Throwable $jxN77557) {
            $jcN77557 = \JR::caught($jxN77557);
            if (($jcN77557 is \java\lang\Exception)) {
                $e = $jcN77557;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'workAreaJTreeMousePressed', $e);
            } else {
                throw $jxN77557;
            }
        }
    }
    public function itemJPopupMenuPopupMenuWillBecomeInvisible_1(dynamic $evt): void {
    }
    public function itemJPopupMenuPopupMenuWillBecomeVisible_1(dynamic $evt): void {
    }
    public function copyJMenuItemMousePressed_1(dynamic $evt): void {
        try {
            $this->copy_0();
        } catch (\Throwable $jxN78769) {
            $jcN78769 = \JR::caught($jxN78769);
            if (($jcN78769 is \java\lang\Exception)) {
                $e = $jcN78769;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'copyJMenuItemMousePressed', $e);
            } else {
                throw $jxN78769;
            }
        }
    }
    public function deleteJMenuItemMousePressed_1(dynamic $evt): void {
        try {
            $selectedTreePathArray = $this->workAreaJTree->getSelectionPaths_0();
            $index = 0;
            for (; ($index < \JR::alen($selectedTreePathArray)); $index = \JR::i32($index + 1)) {
                $treePath = $selectedTreePathArray->a[$index];
                $this->remove_1($treePath);
                $this->updateTree_0();
                $this->expand_0();
                $this->repaint_0();
            }
        } catch (\Throwable $jxN78954) {
            $jcN78954 = \JR::caught($jxN78954);
            if (($jcN78954 is \java\lang\Exception)) {
                $e = $jcN78954;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'deleteJMenuItemMousePressed', $e);
            } else {
                throw $jxN78954;
            }
        }
    }
    public function workAreaPropertiesJPanelMousePressed_1(dynamic $evt): void {
    }
    public function getNode_1(dynamic $a1): dynamic {
        if ((\JR::isArr($a1) || $a1 === null)) {
            return $this->getNode_1_TreePathA($a1);
        }
        if ((\JR::isA($a1, 'TreePath') || $a1 === null)) {
            return $this->getNode_1_TreePath($a1);
        }
        return $this->getNode_1_TreePathA($a1);
    }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 = false;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1) {
            return;
        }
        self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 = true;
    }

    public function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1(): this {
        return $this;
    }
        public function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->workAreaJTreeMousePressed_1($evt);
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 extends \java\lang\Object_ implements \javax\swing\event\PopupMenuListener {
    public dynamic $jouter = null;
    public static bool $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1) {
            return;
        }
        self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 = true;
    }

    public function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function popupMenuCanceled_1(dynamic $evt): void {
        }
        public function popupMenuWillBecomeInvisible_1(dynamic $evt): void {
            $this->jouter->itemJPopupMenuPopupMenuWillBecomeInvisible_1($evt);
        }
        public function popupMenuWillBecomeVisible_1(dynamic $evt): void {
            $this->jouter->itemJPopupMenuPopupMenuWillBecomeVisible_1($evt);
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 = false;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2) {
            return;
        }
        self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 = true;
    }

    public function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2(): this {
        return $this;
    }
        public function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->deleteJMenuItemMousePressed_1($evt);
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 = false;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3) {
            return;
        }
        self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 = true;
    }

    public function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3(): this {
        return $this;
    }
        public function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->copyJMenuItemMousePressed_1($evt);
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 = false;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4) {
            return;
        }
        self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 = true;
    }

    public function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4(): this {
        return $this;
    }
        public function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->rotateJMenuItemMousePressed_1($evt);
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 extends \java\awt\event\MouseAdapter {
    public dynamic $jouter = null;
    public static bool $jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 = false;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5) {
            return;
        }
        self::$jci_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 = true;
    }

    public function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5(): this {
        return $this;
    }
        public function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1(dynamic $jouter): this {
            $this->jinit_MouseAdapter_0();
            $this->initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5();
            $this->jouter = $jouter;
            return $this;
        }
        public function mousePressed_1(dynamic $evt): void {
            $this->jouter->workAreaPropertiesJPanelMousePressed_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_WorkAreaJTreeJPanel(): void {
    \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel::jclinit();
    \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1::jclinit();
    \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1::jclinit();
    \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2::jclinit();
    \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3::jclinit();
    \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4::jclinit();
    \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5::jclinit();
}

