// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\screen;

class LicenseRegistrationTextBox extends \org\allbinary\graphics\form\item\CustomTextBox {
    public dynamic $logUtil = null;
    public dynamic $pleaseWaitPaintable = null;
    public dynamic $paintable = null;
    public static bool $jci_LicenseRegistrationTextBox = false;
    public static dynamic $DISPLAY_COMMAND = null;
    public static dynamic $SUBMIT_COMMAND = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseRegistrationTextBox) {
            return;
        }
        self::$jci_LicenseRegistrationTextBox = true;
        self::$DISPLAY_COMMAND = (new \javax\microedition\lcdui\Command())->jinit_Command_4('Register', \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \javax\microedition\lcdui\Command::$SCREEN, 3);
        self::$SUBMIT_COMMAND = (new \javax\microedition\lcdui\Command())->jinit_Command_4('Submit', \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \javax\microedition\lcdui\Command::$SCREEN, 3);
    }

    public function initFields_LicenseRegistrationTextBox(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->pleaseWaitPaintable = (new \org\allbinary\graphics\paint\SimpleTextPaintable())->jinit_SimpleTextPaintable_2($this->commonStrings->PLEASE_WAIT, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE);
        $this->paintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        return $this;
    }
    public function jinit_LicenseRegistrationTextBox_3(dynamic $cmdListener, dynamic $backgrounBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_CustomTextBox_8($cmdListener, 'Enter Registration Code:', \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, 60, \javax\microedition\lcdui\TextField::$ANY, \javax\microedition\lcdui\Font::getDefaultFont_0(), $backgrounBasicColor, $foregroundBasicColor);
        $this->initFields_LicenseRegistrationTextBox();
        return $this;
    }
    public function initCommands_1(dynamic $cmdListener): void {
        $this->removeAllCommands_0();
        $this->addCommand_1(\org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->CLOSE_AND_SHOW_GAME_CANVAS);
        $this->addCommand_1(\org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->TOGGLE_KEYBOARD);
        $this->addCommand_1(self::$SUBMIT_COMMAND);
        $this->setCommandListener_1($cmdListener);
    }
    public function open_0(): void {
        try {
            $virtualKeyboardEventHandler = \org\allbinary\input\event\VirtualKeyboardEventHandler::getInstance_0();
            $virtualKeyboardEventHandler->fireEvent_1($virtualKeyboardEventHandler->SHOW_EVENT);
        } catch (\Throwable $jxN84885) {
            $jcN84885 = \JR::caught($jxN84885);
            if (($jcN84885 is \java\lang\Exception)) {
                $e = $jcN84885;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'open', $e);
            } else {
                throw $jxN84885;
            }
        }
        parent::open_0();
        $this->paintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->repaint_0();
    }
    public function close_0(): void {
        try {
            $virtualKeyboardEventHandler = \org\allbinary\input\event\VirtualKeyboardEventHandler::getInstance_0();
            $virtualKeyboardEventHandler->fireEvent_1($virtualKeyboardEventHandler->HIDE_EVENT);
        } catch (\Throwable $jxN85158) {
            $jcN85158 = \JR::caught($jxN85158);
            if (($jcN85158 is \java\lang\Exception)) {
                $e = $jcN85158;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'open', $e);
            } else {
                throw $jxN85158;
            }
        }
        $this->paintable = $this->pleaseWaitPaintable;
        $this->repaint_0();
        parent::close_0();
    }
    public function paint_1(dynamic $graphics): void {
        parent::paint_1($graphics);
        $this->paintable->paint_1($graphics);
    }
    public function submit_0(): void {
        $commandListener = $this->getCustomCommandListener_0();
        $commandListener->commandAction_2(self::$SUBMIT_COMMAND, $this);
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseRegistrationTextBox(): void {
    \org\allbinary\game\displayable\screen\LicenseRegistrationTextBox::jclinit();
}

