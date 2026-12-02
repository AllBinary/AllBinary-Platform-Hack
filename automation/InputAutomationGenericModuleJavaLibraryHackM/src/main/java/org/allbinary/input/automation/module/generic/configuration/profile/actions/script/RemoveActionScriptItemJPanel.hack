// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration\profile\actions\script;

class RemoveActionScriptItemJPanel extends \java\awt\Panel {
    public dynamic $logUtil = null;
    public dynamic $genericProfileActionJPanel = null;
    public dynamic $profileActionScriptConditionInterface = null;
    public dynamic $removeJButton = null;
    public static bool $jci_RemoveActionScriptItemJPanel = false;

    public static function jclinit(): void {
        if (self::$jci_RemoveActionScriptItemJPanel) {
            return;
        }
        self::$jci_RemoveActionScriptItemJPanel = true;
    }

    public function initFields_RemoveActionScriptItemJPanel(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_RemoveActionScriptItemJPanel_2(dynamic $genericProfileActionJPanel, dynamic $profileActionScriptConditionInterface): this {
        $this->jinit_Panel_0();
        $this->initFields_RemoveActionScriptItemJPanel();
        $this->initComponents_0();
        $this->genericProfileActionJPanel = $genericProfileActionJPanel;
        $this->profileActionScriptConditionInterface = $profileActionScriptConditionInterface;
        return $this;
    }
    public function initComponents_0(): void {
        $this->removeJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_0());
        $this->removeJButton->setText_1('Remove');
        $this->removeJButton->addActionListener_1((new \org\allbinary\input\automation\module\generic\configuration\profile\actions\script\RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1())->jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1($this));
        $this->add_1($this->removeJButton);
    }
    public function removeJButtonActionPerformed_1(dynamic $evt): void {
        $genericProfileAction = $this->genericProfileActionJPanel->getGenericProfileAction_0();
        if (($genericProfileAction === null)) {
            $this->logUtil->putF_3('GenericProfileAction was null', $this, 'removeJButtonActionPerformed');
            return;
        }
        $genericProfileAction->getGenericProfileActionScript_0()->removeCondition_1($this->profileActionScriptConditionInterface);
        $this->genericProfileActionJPanel->updateProfileActionUI_0();
    }
}

class RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1) {
            return;
        }
        self::$jci_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 = true;
    }

    public function initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->removeJButtonActionPerformed_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_RemoveActionScriptItemJPanel(): void {
    \org\allbinary\input\automation\module\generic\configuration\profile\actions\script\RemoveActionScriptItemJPanel::jclinit();
    \org\allbinary\input\automation\module\generic\configuration\profile\actions\script\RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1::jclinit();
}

