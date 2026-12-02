// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\screen;

class CommandForm extends \javax\microedition\lcdui\Form implements \org\allbinary\graphics\displayable\command\MyCommandInterface, \org\allbinary\game\displayable\canvas\MenuListener {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $repaintProcessor = null;
    public dynamic $commandStack = null;
    public static bool $jci_CommandForm = false;
    public static dynamic $NULL_COMMAND_FORM = null;

    public static function jclinit(): void {
        if (self::$jci_CommandForm) {
            return;
        }
        self::$jci_CommandForm = true;
        self::$NULL_COMMAND_FORM = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_CommandForm(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->repaintProcessor = \org\allbinary\graphics\displayable\screen\ScreenRepaintProcessorFactory::getInstance_0()->create_1($this);
        return $this;
    }
    public static function getNullCommandForm_0(): dynamic {
        if ((\JR::same(self::$NULL_COMMAND_FORM, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$NULL_COMMAND_FORM = (new \org\allbinary\graphics\displayable\screen\CommandForm())->jinit_CommandForm_4(\javax\microedition\lcdui\NullCommandListener::$NULL_COMMAND_LISTENER, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE);
        }
        return self::$NULL_COMMAND_FORM;
    }
    public function jinit_CommandForm_4(dynamic $commandListener, dynamic $formTitle, dynamic $backgrounBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_Form_1($formTitle);
        $this->initFields_CommandForm();
        $this->commandStack = \org\allbinary\logic\StdUtil::getInstance_0()->createStack_0();
        try {
            $this->repaintProcessor->process_0();
        } catch (\Throwable $jxN77155) {
            $jcN77155 = \JR::caught($jxN77155);
            if (($jcN77155 is \java\lang\Exception)) {
                $e = $jcN77155;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN77155;
            }
        }
        return $this;
    }
    public function initCommands_1(dynamic $cmdListener): void {
    }
    public function open_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, 'open');
    }
    public function close_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CLOSE);
    }
    public function update_0(): void {
        $this->repaintProcessor->process_0();
    }
    public function getSourceId_0(): int {
        return 0;
    }
    public function addCommand_1(dynamic $command): void {
        $this->commandStack->push_1($command);
        parent::addCommand_1($command);
    }
    public function removeAllCommands_0(): void {
        $size = $this->commandStack->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            parent::removeCommand_1($this->commandStack->pop_0());
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandForm(): void {
    \org\allbinary\graphics\displayable\screen\CommandForm::jclinit();
}

