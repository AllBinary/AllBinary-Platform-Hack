// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration\profile\actions\script;

class ActionScriptItemJPanel extends \javax\swing\JPanel {
    public dynamic $childActionScriptConditionJPanel = null;
    public dynamic $newActionScriptConditionJPanel = null;
    public dynamic $newActionScriptInputJPanel = null;
    public dynamic $removeJPanel = null;
    public dynamic $scriptItemJPanel = null;
    public static bool $jci_ActionScriptItemJPanel = false;

    public static function jclinit(): void {
        if (self::$jci_ActionScriptItemJPanel) {
            return;
        }
        self::$jci_ActionScriptItemJPanel = true;
    }

    public function initFields_ActionScriptItemJPanel(): this {
        return $this;
    }
    public function jinit_ActionScriptItemJPanel_0(): this {
        $this->jinit_JPanel_0();
        $this->initFields_ActionScriptItemJPanel();
        $this->initComponents_0();
        return $this;
    }
    public function getNewActionScriptInputJPanel_0(): dynamic {
        return $this->newActionScriptInputJPanel;
    }
    public function setNewActionScriptInputJPanel_1(dynamic $newActionScriptInputJPanel): void {
        $this->newActionScriptInputJPanel = $newActionScriptInputJPanel;
    }
    public function getRemoveJPanel_0(): dynamic {
        return $this->removeJPanel;
    }
    public function setRemoveJPanel_1(dynamic $removeJPanel): void {
        $this->removeJPanel = $removeJPanel;
    }
    public function getScriptItemJPanel_0(): dynamic {
        return $this->scriptItemJPanel;
    }
    public function setScriptItemJPanel_1(dynamic $scriptItemJPanel): void {
        $this->scriptItemJPanel = $scriptItemJPanel;
    }
    public function getNewActionScriptConditionJPanel_0(): dynamic {
        return $this->newActionScriptConditionJPanel;
    }
    public function setNewActionScriptConditionJPanel_1(dynamic $newActionScriptConditionJPanel): void {
        $this->newActionScriptConditionJPanel = $newActionScriptConditionJPanel;
    }
    public function getChildActionScriptConditionJPanel_0(): dynamic {
        return $this->childActionScriptConditionJPanel;
    }
    public function setChildActionScriptConditionJPanel_1(dynamic $childActionScriptConditionJPanel): void {
        $this->childActionScriptConditionJPanel = $childActionScriptConditionJPanel;
    }
    public function initComponents_0(): void {
        $this->newActionScriptInputJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->childActionScriptConditionJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->newActionScriptConditionJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->scriptItemJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->removeJPanel = (new \javax\swing\JPanel())->jinit_JPanel_0();
        $this->newActionScriptInputJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        $childActionScriptConditionJPanelLayout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->childActionScriptConditionJPanel);
        $this->childActionScriptConditionJPanel->setLayout_1($childActionScriptConditionJPanelLayout);
        $childActionScriptConditionJPanelLayout->setHorizontalGroup_1($childActionScriptConditionJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 229, \java\lang\Short::$MAX_VALUE));
        $childActionScriptConditionJPanelLayout->setVerticalGroup_1($childActionScriptConditionJPanelLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGap_3(0, 8, \java\lang\Short::$MAX_VALUE));
        $this->newActionScriptConditionJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 0));
        $this->scriptItemJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 1));
        $this->removeJPanel->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 1));
        $this->removeJPanel->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(30, 20));
        $layout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this);
        $this->setLayout_1($layout);
        $layout->setHorizontalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($layout->createSequentialGroup_0()->addComponent_4($this->scriptItemJPanel, \javax\swing\GroupLayout::$PREFERRED_SIZE, 167, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_4($this->removeJPanel, \javax\swing\GroupLayout::$DEFAULT_SIZE, 56, \java\lang\Short::$MAX_VALUE))->addComponent_4($this->newActionScriptInputJPanel, \javax\swing\GroupLayout::$DEFAULT_SIZE, 229, \java\lang\Short::$MAX_VALUE)->addComponent_4($this->newActionScriptConditionJPanel, \javax\swing\GroupLayout::$DEFAULT_SIZE, 229, \java\lang\Short::$MAX_VALUE)->addComponent_4($this->childActionScriptConditionJPanel, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE));
        $layout->setVerticalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($layout->createSequentialGroup_0()->addGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_4($this->scriptItemJPanel, \javax\swing\GroupLayout::$DEFAULT_SIZE, 31, \java\lang\Short::$MAX_VALUE)->addComponent_5($this->removeJPanel, \javax\swing\GroupLayout::$Alignment->TRAILING, \javax\swing\GroupLayout::$DEFAULT_SIZE, 31, \java\lang\Short::$MAX_VALUE))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_4($this->childActionScriptConditionJPanel, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_4($this->newActionScriptConditionJPanel, \javax\swing\GroupLayout::$PREFERRED_SIZE, 28, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_4($this->newActionScriptInputJPanel, \javax\swing\GroupLayout::$PREFERRED_SIZE, 30, \javax\swing\GroupLayout::$PREFERRED_SIZE)));
    }
}

<<__DynamicallyCallable>>
function jclinit_ActionScriptItemJPanel(): void {
    \org\allbinary\input\automation\module\generic\configuration\profile\actions\script\ActionScriptItemJPanel::jclinit();
}

