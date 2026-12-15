// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea;

class WorkAreaJPanel extends \javax\swing\JPanel implements \org\allbinary\graphics\j2me\workarea\WorkAreaJPanelInterface, \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventListener, \java\util\EventListener, \java\lang\Runnable {
    public dynamic $logUtil = null;
    public dynamic $canvasJPanelList = null;
    public dynamic $canvasHolderJPanel = null;
    public dynamic $name = null;
    public int $selectedFrame = 0;
    public dynamic $propertiesJPanel = null;
    public dynamic $workAreaJTreeJPanel = null;
    public bool $isPlaying = false;
    public dynamic $innerJPanel = null;
    public static bool $jci_WorkAreaJPanel = false;
    public static dynamic $document = null;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJPanel) {
            return;
        }
        self::$jci_WorkAreaJPanel = true;
    }

    public function initFields_WorkAreaJPanel(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->isPlaying = false;
        return $this;
    }
    public function jinit_WorkAreaJPanel_4(dynamic $name, dynamic $dimension, int $x, int $y): this {
        $this->jinit_JPanel_0();
        $this->initFields_WorkAreaJPanel();
        try {
            $this->initComponents_0();
            $this->name = $name;
            $this->initMyComponents_1($dimension);
            $this->workAreaJTreeJPanel = (new \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel())->jinit_WorkAreaJTreeJPanel_1($this->name);
            $canvasJPanel = (new \org\allbinary\graphics\j2me\workarea\canvas\CanvasJPanel())->jinit_CanvasJPanel_4($this->workAreaJTreeJPanel, $this->getSize_0(), $x, $y);
            $this->canvasJPanelList->add_1($canvasJPanel);
            $this->selectedFrame = 0;
            $this->propertiesJPanel->set_1($this->workAreaJTreeJPanel);
            $this->canvasHolderJPanel->add_1($canvasJPanel);
        } catch (\Throwable $jxN78683) {
            $jcN78683 = \JR::caught($jxN78683);
            if (($jcN78683 is \java\lang\Exception)) {
                $e = $jcN78683;
            throw \JR::t($e);
            } else {
                throw $jxN78683;
            }
        }
        return $this;
    }
    public function jinit_WorkAreaJPanel_2(dynamic $workAreaDom, dynamic $dimension): this {
        $this->jinit_JPanel_0();
        $this->initFields_WorkAreaJPanel();
        try {
            $this->initComponents_0();
            $this->name = $workAreaDom->getName_0();
            $this->initMyComponents_1($dimension);
            $canvasNodeList = $workAreaDom->getCanvasNodes_0();
            $numberOfFrames = $canvasNodeList->size_0();
            $index = 0;
            for (; ($index < $numberOfFrames); $index = \JR::i32($index + 1)) {
                $node = $canvasNodeList->get_1($index);
                $canvasJPanel = (new \org\allbinary\graphics\j2me\workarea\canvas\CanvasJPanel())->jinit_CanvasJPanel_3($this->workAreaJTreeJPanel, $this->getSize_0(), (new \org\allbinary\graphics\j2me\workarea\canvas\CanvasDom())->jinit_CanvasDom_1($node));
                $this->canvasJPanelList->add_1($canvasJPanel);
            }
            $this->selectedFrame = 0;
            $this->canvasHolderJPanel->add_1($this->getCurrentFrame_0());
            $this->propertiesJPanel->set_1($this->workAreaJTreeJPanel);
        } catch (\Throwable $jxN79170) {
            $jcN79170 = \JR::caught($jxN79170);
            if (($jcN79170 is \java\lang\Exception)) {
                $e = $jcN79170;
            if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$LOADINGERROR)) {
                $this->logUtil->put_4('Constructor Error', $this, 'WorkAreaJPanel', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN79170;
            }
        }
        return $this;
    }
    public function initMyComponents_1(dynamic $dimension): void {
        $this->workAreaJTreeJPanel = (new \org\allbinary\graphics\j2me\workarea\WorkAreaJTreeJPanel())->jinit_WorkAreaJTreeJPanel_1($this->name);
        $this->canvasHolderJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->canvasHolderJPanel->setSize_1($dimension);
        $this->canvasHolderJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 1));
        $this->setSize_1($dimension);
        $this->canvasJPanelList = (new \java\util\LinkedList())->jinit_LinkedList_0();
        $gridBagLayout = (new \java\awt\GridBagLayout())->jinit_GridBagLayout_0();
        $gridBagConstraints = (new \java\awt\GridBagConstraints())->jinit_GridBagConstraints_0();
        $this->innerJPanel->setLayout_1($gridBagLayout);
        $gridBagConstraints->gridx = 0;
        $gridBagConstraints->gridy = 0;
        $gridBagConstraints->gridwidth = 1;
        $gridBagConstraints->fill = \java\awt\GridBagConstraints::$BOTH;
        $gridBagConstraints->weightx = 0.05;
        $gridBagConstraints->weighty = 0.05;
        $toolJPanel = (new \org\allbinary\graphics\j2me\workarea\tools\ToolJPanel())->jinit_ToolJPanel_0();
        $gridBagLayout->setConstraints_2($toolJPanel, $gridBagConstraints);
        $this->innerJPanel->add_1($toolJPanel);
        $gridBagConstraints = (new \java\awt\GridBagConstraints())->jinit_GridBagConstraints_0();
        $gridBagConstraints->gridx = 1;
        $gridBagConstraints->gridy = 0;
        $gridBagConstraints->gridwidth = 6;
        $gridBagConstraints->fill = \java\awt\GridBagConstraints::$BOTH;
        $gridBagConstraints->weightx = 1;
        $gridBagConstraints->weighty = 1;
        $gridBagLayout->setConstraints_2($this->canvasHolderJPanel, $gridBagConstraints);
        $this->innerJPanel->add_1($this->canvasHolderJPanel);
        $gridBagConstraints = (new \java\awt\GridBagConstraints())->jinit_GridBagConstraints_0();
        $gridBagConstraints->gridx = 8;
        $gridBagConstraints->gridy = 0;
        $gridBagConstraints->gridwidth = \java\awt\GridBagConstraints::$REMAINDER;
        $gridBagConstraints->fill = \java\awt\GridBagConstraints::$BOTH;
        $gridBagConstraints->weightx = 0.1;
        $gridBagConstraints->weighty = 0.1;
        $this->propertiesJPanel = (new \org\allbinary\graphics\j2me\workarea\properties\PropertiesJPanel())->jinit_PropertiesJPanel_0();
        $gridBagLayout->setConstraints_2($this->propertiesJPanel, $gridBagConstraints);
        $this->innerJPanel->add_1($this->propertiesJPanel);
        \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventService::addListener_1($this);
    }
    public function getCanvasHashMap_0(): dynamic {
        $canvasJPanelHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $size = $this->canvasJPanelList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $canvasJPanel = $this->canvasJPanelList->get_1($index);
            $canvasJPanelHashMap->put_2($canvasJPanel->getTreeNode_0(), \JR::box('Integer', $index));
        }
        return $canvasJPanelHashMap;
    }
    public function play_0(): void {
        $this->isPlaying = true;
    }
    public function stop_0(): void {
        $this->isPlaying = false;
    }
    public function isPlaying_0(): bool {
        return $this->isPlaying;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setName_1(dynamic $value): void {
        $this->name = $value;
    }
    public function disableCanvas_0(): void {
        $this->canvasHolderJPanel->removeAll_0();
    }
    public function enableCanvas_0(): void {
        $this->canvasHolderJPanel->add_1($this->getCurrentFrame_0());
    }
    public function deselect_0(): void {
        parent::setVisible_1(false);
    }
    public function select_0(): void {
        parent::setVisible_1(true);
        if (($this->canvasHolderJPanel->getComponentCount_0() == 1)) {
            $component = $this->canvasHolderJPanel->getComponent_1(0);
            if (($component !== null)) {
                $component->repaint_0();
            }
        }
    }
    public function changeZoom_1(int $factor): void {
        $size = $this->canvasJPanelList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $canvasJPanel = $this->canvasJPanelList->get_1($index);
            $canvasJPanel->getGrid_0()->setZoom_1(\JR::i32($canvasJPanel->getGrid_0()->getZoom_0() + $factor));
        }
    }
    public function getCurrentFrame_0(): dynamic {
        return $this->canvasJPanelList->get_1($this->selectedFrame);
    }
    public function initDuplicate_1(dynamic $newCanvasJPanel): void {
        if (($newCanvasJPanel !== null)) {
            $this->canvasJPanelList->add_1($newCanvasJPanel);
            $this->select_1(\JR::i32($this->canvasJPanelList->size_0() - 1));
        }
    }
    public function duplicate_1_MutableTreeNode(dynamic $treeNode): void {
        $canvasJPanelHashMap = $this->getCanvasHashMap_0();
        if ($canvasJPanelHashMap->containsKey_1($treeNode)) {
            $frameInteger = $canvasJPanelHashMap->get_1($treeNode);
            $canvasJPanel = $this->canvasJPanelList->get_1(\JN::intValue_0($frameInteger));
            $this->initDuplicate_1($canvasJPanel->duplicate_0());
        }
    }
    public function autoRotate_2(int $increments, int $totalAngle): void {
        $incrementAngle = (\JR::idiv($totalAngle, $increments));
        $index = 1;
        for (; ($index < $increments); $index = \JR::i32($index + 1)) {
            $canvasJPanel = $this->getCurrentFrame_0();
            $newCanvasJPanel = $canvasJPanel->duplicate_0();
            $newCanvasJPanel->setAngle_1(\JR::i32($incrementAngle * $index));
            $this->initDuplicate_1($newCanvasJPanel);
        }
    }
    public function explodeAll_0(): void {
        $canvasJPanel = $this->getCurrentFrame_0();
        $canvasJPanel->explodeAll_0();
    }
    public function autoExplode_2(int $numberOfFrames, int $explodeType): void {
        $index = 1;
        for (; ($index < $numberOfFrames); $index = \JR::i32($index + 1)) {
            $canvasJPanel = $this->getCurrentFrame_0();
            $newCanvasJPanel = $canvasJPanel->duplicate_0();
            $newCanvasJPanel->explode_2(\JR::i32($index + 1), $explodeType);
            $this->initDuplicate_1($newCanvasJPanel);
        }
    }
    public function autoMirror_0(): void {
        $canvasJPanel = $this->getCurrentFrame_0();
        $newCanvasJPanel = $canvasJPanel->duplicate_0();
        $newCanvasJPanel->mirror_0();
        $this->initDuplicate_1($newCanvasJPanel);
    }
    public function select_1_int(int $index): void {
        if (($index < $this->canvasJPanelList->size_0())) {
            $canvasJPanel = $this->canvasJPanelList->get_1($index);
            if (($canvasJPanel !== null)) {
                $this->canvasHolderJPanel->removeAll_0();
                $this->canvasHolderJPanel->add_1($canvasJPanel);
                $this->selectedFrame = $index;
                $canvasJPanel->changed_0();
                $this->canvasHolderJPanel->repaint_0();
                $canvasJPanel->repaint_0();
            }
        }
    }
    public function select_1_MutableTreeNode(dynamic $treeNode): void {
        $canvasJPanelHashMap = $this->getCanvasHashMap_0();
        $frameInteger = $canvasJPanelHashMap->get_1($treeNode);
        if (($frameInteger !== null)) {
            $this->select_1(\JN::intValue_0($frameInteger));
        }
    }
    public static function getDocument_0(): dynamic {
        return self::$document;
    }
    public function toDocument_0(): dynamic {
        self::$document = \org\allbinary\dom\DomHelper::getInstance_0()->createDocument_0();
        $workAreaNode = self::$document->createElement_1(\org\allbinary\graphics\j2me\workarea\WorkAreaDom::$WORKAREA);
        $nameNode = self::$document->createElement_1(\org\allbinary\graphics\j2me\workarea\WorkAreaDom::$NAME);
        $nameTextNode = self::$document->createTextNode_1($this->name);
        $nameNode->appendChild_1($nameTextNode);
        $framesNode = self::$document->createElement_1(\org\allbinary\graphics\j2me\workarea\WorkAreaDom::$FRAMES);
        $size = $this->canvasJPanelList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $canvasJPanel = $this->canvasJPanelList->get_1($index);
            $framesNode->appendChild_1($canvasJPanel->toDom_0());
        }
        $workAreaNode->appendChild_1($nameNode);
        $workAreaNode->appendChild_1($framesNode);
        self::$document->appendChild_1($workAreaNode);
        return self::$document;
    }
    public function initComponents_0(): void {
        $this->innerJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 1));
        $this->innerJPanel->addKeyListener_1((new \org\allbinary\graphics\j2me\workarea\WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1())->jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1($this));
        $this->add_1($this->innerJPanel);
    }
    public function innerJPanelKeyReleased_1(dynamic $evt): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Key Pressed1');
    }
    public function innerJPanelKeyPressed_1(dynamic $evt): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Key Pressed2');
    }
    public function innerJPanelKeyTyped_1(dynamic $evt): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Key Pressed3');
    }
    public function keyPressed_1(dynamic $keyEvent): void {
        $this->getCurrentFrame_0()->keyPressed_1($keyEvent);
    }
    public function keyReleased_1(dynamic $keyEvent): void {
    }
    public function keyTyped_1(dynamic $keyEvent): void {
    }
    public function delete_1(dynamic $evt): void {
        $canvasJPanelHashMap = $this->getCanvasHashMap_0();
        if ($canvasJPanelHashMap->containsKey_1($evt->getTreeNode_0())) {
            $this->canvasHolderJPanel->removeAll_0();
            $frameInt = $canvasJPanelHashMap->get_1($evt->getTreeNode_0());
            $this->canvasJPanelList->remove_1(\JN::intValue_0($frameInt));
            $this->select_1(\JN::intValue_0($frameInt));
        }
    }
    public function duplicate_1_MyCanvasEvent(dynamic $evt): void {
        $this->duplicate_1($evt->getTreeNode_0());
    }
    public function select_1_MyCanvasEvent(dynamic $evt): void {
        $this->select_1($evt->getTreeNode_0());
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Frame Selected');
    }
    public function rotate_1(dynamic $evt): void {
        $canvasJPanelHashMap = $this->getCanvasHashMap_0();
        $treeNode = $evt->getTreeNode_0();
        $frameInt = $canvasJPanelHashMap->get_1($evt->getTreeNode_0());
        $canvasJPanel = $this->canvasJPanelList->get_1(\JN::intValue_0($frameInt));
        if (($canvasJPanel !== null)) {
            $canvasJPanel->addAngle_1($evt->getAngle_0());
            $this->select_1(\JN::intValue_0($frameInt));
        }
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Canvas Rotated');
    }
    public function explode_1(dynamic $evt): void {
        $this->explodeAll_0();
    }
    public function autoExplode_1(dynamic $evt): void {
        $this->autoExplode_2(10, 0);
    }
    public function center_0(): void {
        $canvasJPanel = $this->getCurrentFrame_0();
        $canvasJPanel->center_0();
    }
    public function center_1(dynamic $evt): void {
        $this->center_0();
    }
    public function run_0(): void {
        try {
            while (true) {
                if ($this->isPlaying_0()) {
                    $size = $this->canvasJPanelList->size_0();
                    $index = 0;
                    for (; ($index < $size); $index = \JR::i32($index + 1)) {
                        if ((!$this->isPlaying_0())) {
                            break;
                        }
                        $this->select_1($index);
                        \java\lang\Thread::sleep_1(100);
                    }
                } else {
                    \java\lang\Thread::sleep_1(500);
                }
                \java\lang\Thread::sleep_1(250);
            }
        } catch (\Throwable $jxN87317) {
            $jcN87317 = \JR::caught($jxN87317);
            if (($jcN87317 is \java\lang\Exception)) {
                $e = $jcN87317;
            } else {
                throw $jxN87317;
            }
        }
    }
    public function duplicate_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'MutableTreeNode') || $a1 === null)) {
            $this->duplicate_1_MutableTreeNode($a1); return;
        }
        if ((\JR::isA($a1, 'MyCanvasEvent') || $a1 === null)) {
            $this->duplicate_1_MyCanvasEvent($a1); return;
        }
        $this->duplicate_1_MutableTreeNode($a1); return;
    }
    public function select_1(mixed $a1): void {
        if (\JR::isInt($a1)) {
            $this->select_1_int(\JR::asInt($a1)); return;
        }
        if ((\JR::isA($a1, 'MutableTreeNode') || $a1 === null)) {
            $this->select_1_MutableTreeNode(\JR::dyn($a1)); return;
        }
        if ((\JR::isA($a1, 'MyCanvasEvent') || $a1 === null)) {
            $this->select_1_MyCanvasEvent(\JR::dyn($a1)); return;
        }
        $this->select_1_int(\JR::asInt($a1)); return;
    }
}

class WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 extends \java\awt\event\KeyAdapter {
    public dynamic $jouter = null;
    public static bool $jci_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1) {
            return;
        }
        self::$jci_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 = true;
    }

    public function initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_KeyAdapter_0();
            $this->initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function keyTyped_1(dynamic $evt): void {
            $this->jouter->innerJPanelKeyTyped_1($evt);
        }
        public function keyPressed_1(dynamic $evt): void {
            $this->jouter->innerJPanelKeyPressed_1($evt);
        }
        public function keyReleased_1(dynamic $evt): void {
            $this->jouter->innerJPanelKeyReleased_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_WorkAreaJPanel(): void {
    \org\allbinary\graphics\j2me\workarea\WorkAreaJPanel::jclinit();
    \org\allbinary\graphics\j2me\workarea\WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1::jclinit();
}

