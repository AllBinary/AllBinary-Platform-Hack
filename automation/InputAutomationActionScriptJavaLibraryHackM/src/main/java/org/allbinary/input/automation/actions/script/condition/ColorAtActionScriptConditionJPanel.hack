// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition;

class ColorAtActionScriptConditionJPanel extends \javax\swing\JPanel {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $colorAtActionScriptConditionInterface = null;
    public dynamic $blueJLabel = null;
    public dynamic $colorAtActionJButton = null;
    public dynamic $colorAtActionJDialog = null;
    public dynamic $colorAtXJTextField = null;
    public dynamic $colorAtYJTextField = null;
    public dynamic $colorRangeJLabel = null;
    public dynamic $greenJLabel = null;
    public dynamic $jLabel1 = null;
    public dynamic $locationJLabel = null;
    public dynamic $maxBlueJTextField = null;
    public dynamic $maxGreenJTextField = null;
    public dynamic $maxJLabel = null;
    public dynamic $maxRedJTextField = null;
    public dynamic $minBlueJTextField = null;
    public dynamic $minGreenJTextField = null;
    public dynamic $minJLabel = null;
    public dynamic $minRedJTextField = null;
    public dynamic $okJButton = null;
    public dynamic $redJLabel = null;
    public dynamic $titleJLabel = null;
    public dynamic $xJLabel = null;
    public dynamic $yJLabel = null;
    public static bool $jci_ColorAtActionScriptConditionJPanel = false;

    public static function jclinit(): void {
        if (self::$jci_ColorAtActionScriptConditionJPanel) {
            return;
        }
        self::$jci_ColorAtActionScriptConditionJPanel = true;
    }

    public function initFields_ColorAtActionScriptConditionJPanel(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_ColorAtActionScriptConditionJPanel_1(dynamic $colorAtActionScriptConditionInterface): this {
        $this->jinit_JPanel_0();
        $this->initFields_ColorAtActionScriptConditionJPanel();
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        $this->initComponents_0();
        $this->colorAtActionScriptConditionInterface = $colorAtActionScriptConditionInterface;
        $this->set_0();
        return $this;
    }
    public function set_0(): void {
        $colorRangeInterface = $this->colorAtActionScriptConditionInterface->getColorRangeInterface_0();
        $this->getMinRedJTextField_0()->setText_1(\java\lang\Integer::toString_1($colorRangeInterface->getMinRed_0()));
        $this->getMaxRedJTextField_0()->setText_1(\java\lang\Integer::toString_1($colorRangeInterface->getMaxRed_0()));
        $this->getMinGreenJTextField_0()->setText_1(\java\lang\Integer::toString_1($colorRangeInterface->getMinGreen_0()));
        $this->getMaxGreenJTextField_0()->setText_1(\java\lang\Integer::toString_1($colorRangeInterface->getMaxGreen_0()));
        $this->getMinBlueJTextField_0()->setText_1(\java\lang\Integer::toString_1($colorRangeInterface->getMinBlue_0()));
        $this->getMaxBlueJTextField_0()->setText_1(\java\lang\Integer::toString_1($colorRangeInterface->getMaxBlue_0()));
        $this->getColorAtXJTextField_0()->setText_1(\java\lang\Integer::toString_1($this->colorAtActionScriptConditionInterface->getPoint_0()->x));
        $this->getColorAtYJTextField_0()->setText_1(\java\lang\Integer::toString_1($this->colorAtActionScriptConditionInterface->getPoint_0()->y));
        $this->colorAtActionScriptConditionInterface->log_0();
    }
    public function update_0(): void {
        $colorRangeInterface = $this->colorAtActionScriptConditionInterface->getColorRangeInterface_0();
        $colorRangeInterface->setMinRed_1(\JV::intValue_0(\java\lang\Integer::valueOf_1($this->getMinRedJTextField_0()->getText_0())));
        $colorRangeInterface->setMaxRed_1(\JV::intValue_0(\java\lang\Integer::valueOf_1($this->getMaxRedJTextField_0()->getText_0())));
        $colorRangeInterface->setMinGreen_1(\JV::intValue_0(\java\lang\Integer::valueOf_1($this->getMinGreenJTextField_0()->getText_0())));
        $colorRangeInterface->setMaxGreen_1(\JV::intValue_0(\java\lang\Integer::valueOf_1($this->getMaxGreenJTextField_0()->getText_0())));
        $colorRangeInterface->setMinBlue_1(\JV::intValue_0(\java\lang\Integer::valueOf_1($this->getMinBlueJTextField_0()->getText_0())));
        $colorRangeInterface->setMaxBlue_1(\JV::intValue_0(\java\lang\Integer::valueOf_1($this->getMaxBlueJTextField_0()->getText_0())));
        $xString = $this->getColorAtXJTextField_0()->getText_0();
        if (((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($xString)) && \org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isNumber_1($xString))) {
            $this->colorAtActionScriptConditionInterface->getPoint_0()->x = \java\lang\Integer::parseInt_1($xString);
        }
        $yString = $this->getColorAtYJTextField_0()->getText_0();
        if (((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($yString)) && \org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isNumber_1($yString))) {
            $this->colorAtActionScriptConditionInterface->getPoint_0()->y = \java\lang\Integer::parseInt_1($xString);
        }
        $this->colorAtActionScriptConditionInterface->log_0();
    }
    public function getColorAtXJTextField_0(): dynamic {
        return $this->colorAtXJTextField;
    }
    public function setColorAtXJTextField_1(dynamic $colorAtXJTextField): void {
        $this->colorAtXJTextField = $colorAtXJTextField;
    }
    public function getColorAtYJTextField_0(): dynamic {
        return $this->colorAtYJTextField;
    }
    public function setColorAtYJTextField_1(dynamic $colorAtYJTextField): void {
        $this->colorAtYJTextField = $colorAtYJTextField;
    }
    public function getMaxBlueJTextField_0(): dynamic {
        return $this->maxBlueJTextField;
    }
    public function setMaxBlueJTextField_1(dynamic $maxBlueJTextField): void {
        $this->maxBlueJTextField = $maxBlueJTextField;
    }
    public function getMaxGreenJTextField_0(): dynamic {
        return $this->maxGreenJTextField;
    }
    public function setMaxGreenJTextField_1(dynamic $maxGreenJTextField): void {
        $this->maxGreenJTextField = $maxGreenJTextField;
    }
    public function getMaxRedJTextField_0(): dynamic {
        return $this->maxRedJTextField;
    }
    public function setMaxRedJTextField_1(dynamic $maxRedJTextField): void {
        $this->maxRedJTextField = $maxRedJTextField;
    }
    public function getMinBlueJTextField_0(): dynamic {
        return $this->minBlueJTextField;
    }
    public function setMinBlueJTextField_1(dynamic $minBlueJTextField): void {
        $this->minBlueJTextField = $minBlueJTextField;
    }
    public function getMinGreenJTextField_0(): dynamic {
        return $this->minGreenJTextField;
    }
    public function setMinGreenJTextField_1(dynamic $minGreenJTextField): void {
        $this->minGreenJTextField = $minGreenJTextField;
    }
    public function getMinRedJTextField_0(): dynamic {
        return $this->minRedJTextField;
    }
    public function setMinRedJTextField_1(dynamic $minRedJTextField): void {
        $this->minRedJTextField = $minRedJTextField;
    }
    public function getYJLabel_0(): dynamic {
        return $this->yJLabel;
    }
    public function setYJLabel_1(dynamic $yJLabel): void {
        $this->yJLabel = $yJLabel;
    }
    public function getColorAtActionJDialog_0(): dynamic {
        return $this->colorAtActionJDialog;
    }
    public function setColorAtActionJDialog_1(dynamic $colorAtActionJDialog): void {
        $this->colorAtActionJDialog = $colorAtActionJDialog;
    }
    public function initComponents_0(): void {
        $this->colorAtActionJDialog = (new \javax\swing\JDialog())->jinit_JDialog_0();
        $this->titleJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->locationJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->colorAtXJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
        $this->xJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->yJLabel = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->colorAtYJTextField = (new \javax\swing\JTextField())->jinit_JTextField_0();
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
        $this->colorAtActionJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->jLabel1 = (new \javax\swing\JLabel())->jinit_JLabel_0();
        $this->colorAtActionJDialog->setMinimumSize_1((new \java\awt\Dimension())->jinit_Dimension_2(350, 250));
        $this->titleJLabel->setText_1('              Color At Action Options            ');
        $this->locationJLabel->setText_1('Location:');
        $this->xJLabel->setText_1('X:');
        $this->yJLabel->setText_1('Y:');
        $this->colorRangeJLabel->setText_1('Color Range');
        $this->redJLabel->setText_1('Red:');
        $this->minJLabel->setText_1('Minimum');
        $this->maxJLabel->setText_1('Maximum');
        $this->greenJLabel->setText_1('Green:');
        $this->blueJLabel->setText_1('Blue:');
        $this->okJButton->setText_1('OK');
        $this->okJButton->addActionListener_1((new \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1())->jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1($this));
        $colorAtActionJDialogLayout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this->colorAtActionJDialog->getContentPane_0());
        $this->colorAtActionJDialog->getContentPane_0()->setLayout_1($colorAtActionJDialogLayout);
        $colorAtActionJDialogLayout->setHorizontalGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($colorAtActionJDialogLayout->createSequentialGroup_0()->addContainerGap_0()->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($colorAtActionJDialogLayout->createSequentialGroup_0()->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->TRAILING)->addComponent_1($this->okJButton)->addGroup_1($colorAtActionJDialogLayout->createSequentialGroup_0()->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_2(\javax\swing\GroupLayout::$Alignment->LEADING, false)->addGroup_1($colorAtActionJDialogLayout->createSequentialGroup_0()->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_1($this->blueJLabel)->addComponent_1($this->greenJLabel)->addComponent_1($this->redJLabel)->addComponent_1($this->colorRangeJLabel))->addGap_3(29, 29, 29))->addGroup_2(\javax\swing\GroupLayout::$Alignment->TRAILING, $colorAtActionJDialogLayout->createSequentialGroup_0()->addComponent_1($this->locationJLabel)->addPreferredGap_3(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED, \javax\swing\GroupLayout::$DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)->addComponent_1($this->xJLabel)->addGap_3(18, 18, 18)))->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addComponent_4($this->minBlueJTextField, \javax\swing\GroupLayout::$DEFAULT_SIZE, 40, \java\lang\Short::$MAX_VALUE)->addComponent_4($this->minGreenJTextField, \javax\swing\GroupLayout::$DEFAULT_SIZE, 40, \java\lang\Short::$MAX_VALUE)->addComponent_5($this->minJLabel, \javax\swing\GroupLayout::$Alignment->TRAILING, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)->addComponent_4($this->minRedJTextField, \javax\swing\GroupLayout::$DEFAULT_SIZE, 40, \java\lang\Short::$MAX_VALUE)->addComponent_4($this->colorAtXJTextField, \javax\swing\GroupLayout::$DEFAULT_SIZE, 40, \java\lang\Short::$MAX_VALUE))->addGap_3(16, 16, 16)))->addGap_3(6, 6, 6)->addComponent_1($this->yJLabel)->addGap_3(24, 24, 24)->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->TRAILING)->addComponent_5($this->maxJLabel, \javax\swing\GroupLayout::$Alignment->LEADING, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \java\lang\Short::$MAX_VALUE)->addGroup_2(\javax\swing\GroupLayout::$Alignment->LEADING, $colorAtActionJDialogLayout->createSequentialGroup_0()->addGap_3(1, 1, 1)->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_2(\javax\swing\GroupLayout::$Alignment->LEADING, false)->addComponent_2($this->maxBlueJTextField, \javax\swing\GroupLayout::$Alignment->TRAILING)->addComponent_5($this->maxRedJTextField, \javax\swing\GroupLayout::$Alignment->TRAILING, \javax\swing\GroupLayout::$DEFAULT_SIZE, 43, \java\lang\Short::$MAX_VALUE)->addComponent_5($this->maxGreenJTextField, \javax\swing\GroupLayout::$Alignment->TRAILING, \javax\swing\GroupLayout::$PREFERRED_SIZE, 43, \javax\swing\GroupLayout::$PREFERRED_SIZE)))->addComponent_5($this->colorAtYJTextField, \javax\swing\GroupLayout::$Alignment->LEADING, \javax\swing\GroupLayout::$DEFAULT_SIZE, 44, \java\lang\Short::$MAX_VALUE))->addGap_3(22, 22, 22))->addGroup_2(\javax\swing\GroupLayout::$Alignment->TRAILING, $colorAtActionJDialogLayout->createSequentialGroup_0()->addComponent_1($this->titleJLabel)->addGap_3(33, 33, 33)))));
        $colorAtActionJDialogLayout->setVerticalGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($colorAtActionJDialogLayout->createSequentialGroup_0()->addContainerGap_0()->addComponent_1($this->titleJLabel)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($colorAtActionJDialogLayout->createSequentialGroup_0()->addGap_3(15, 15, 15)->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->xJLabel)->addComponent_1($this->locationJLabel)->addComponent_4($this->colorAtXJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addComponent_1($this->yJLabel))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->minJLabel)->addComponent_1($this->colorRangeJLabel))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_4($this->minRedJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addComponent_1($this->redJLabel))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->greenJLabel)->addComponent_4($this->minGreenJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE))->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addGroup_1($colorAtActionJDialogLayout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->blueJLabel)->addComponent_4($this->minBlueJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE))->addPreferredGap_3(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED, 17, \java\lang\Short::$MAX_VALUE)->addComponent_1($this->okJButton))->addGroup_1($colorAtActionJDialogLayout->createSequentialGroup_0()->addGap_3(14, 14, 14)->addComponent_4($this->colorAtYJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_1($this->maxJLabel)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_4($this->maxRedJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_4($this->maxGreenJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)->addPreferredGap_1(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED)->addComponent_4($this->maxBlueJTextField, \javax\swing\GroupLayout::$PREFERRED_SIZE, \javax\swing\GroupLayout::$DEFAULT_SIZE, \javax\swing\GroupLayout::$PREFERRED_SIZE)))->addContainerGap_0()));
        $this->setPreferredSize_1((new \java\awt\Dimension())->jinit_Dimension_2(100, 0));
        $this->colorAtActionJButton->setText_1('Edit');
        $this->colorAtActionJButton->addActionListener_1((new \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2())->jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1($this));
        $this->jLabel1->setText_1('Color At:');
        $layout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this);
        $this->setLayout_1($layout);
        $layout->setHorizontalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($layout->createSequentialGroup_0()->addComponent_1($this->jLabel1)->addPreferredGap_3(\javax\swing\LayoutStyle::$ComponentPlacement->RELATED, 15, \java\lang\Short::$MAX_VALUE)->addComponent_1($this->colorAtActionJButton)));
        $layout->setVerticalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->BASELINE)->addComponent_1($this->jLabel1)->addComponent_1($this->colorAtActionJButton)));
    }
    public function okJButtonActionPerformed_1(dynamic $evt): void {
        $this->update_0();
        $this->getColorAtActionJDialog_0()->setVisible_1(false);
    }
    public function colorAtActionJButtonActionPerformed_1(dynamic $evt): void {
        $this->getColorAtActionJDialog_0()->setVisible_1(true);
    }
}

class ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1) {
            return;
        }
        self::$jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 = true;
    }

    public function initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->okJButtonActionPerformed_1($evt);
        }
}

class ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 = false;

    public static function jclinit(): void {
        if (self::$jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2) {
            return;
        }
        self::$jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 = true;
    }

    public function initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2(): this {
        return $this;
    }
        public function jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->colorAtActionJButtonActionPerformed_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_ColorAtActionScriptConditionJPanel(): void {
    \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionJPanel::jclinit();
    \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1::jclinit();
    \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2::jclinit();
}

