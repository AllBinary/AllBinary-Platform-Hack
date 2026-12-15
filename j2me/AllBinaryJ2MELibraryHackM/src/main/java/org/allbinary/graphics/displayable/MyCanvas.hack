// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable;

class MyCanvas extends \javax\microedition\lcdui\Canvas implements \org\allbinary\graphics\displayable\DisplayableInterface, \org\allbinary\graphics\displayable\command\MyCommandInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $canvasStrings = null;
    public dynamic $stringUtil = null;
    public dynamic $displayInfo = null;
    public dynamic $name = null;
    public dynamic $childNameList = null;
    public dynamic $commandStack = null;
    public dynamic $commandListener = null;
    public bool $paused = false;
    public dynamic $touchME = null;
    public static bool $jci_MyCanvas = false;

    public static function jclinit(): void {
        if (self::$jci_MyCanvas) {
            return;
        }
        self::$jci_MyCanvas = true;
    }

    public function initFields_MyCanvas(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->canvasStrings = \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->commandListener = \javax\microedition\lcdui\NullCommandListener::$NULL_COMMAND_LISTENER;
        $this->touchME = (new \org\allbinary\input\TouchJ2ME())->jinit_TouchJ2ME_0();
        return $this;
    }
    public function jinit_MyCanvas_2(dynamic $name, dynamic $childNameList): this {
        $this->jinit_Canvas_0();
        $this->initFields_MyCanvas();
        $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, $this->commonStrings->CONSTRUCTOR);
        $this->displayInfo->update_2($this, $this->canvasStrings->CONSTRUCTOR);
        $this->name = $name;
        $this->childNameList = $childNameList;
        $this->commandStack = \org\allbinary\logic\StdUtil::getInstance_0()->createStack_0();
        return $this;
    }
    public function getWidth_0(): int {
        return parent::getWidth_0();
    }
    public function getHeight_0(): int {
        return parent::getHeight_0();
    }
    public function setFullScreenMode_1(bool $mode): void {
        parent::setFullScreenMode_1($mode);
        $this->displayInfo->update_2($this, $this->canvasStrings->SET_FULL_SCREEN_MODE);
    }
    public function sizeChanged_2(int $w, int $h): void {
        $this->displayInfo->update_2($this, $this->canvasStrings->SIZE_CHANGED);
    }
    public function getCommandStack_0(): dynamic {
        return $this->commandStack;
    }
    public function isCommand_1(dynamic $command): bool {
        return $this->commandStack->contains_1($command);
    }
    public function addCommand_1(dynamic $command): void {
        if ((!$this->commandStack->contains_1($command))) {
            $this->commandStack->push_1($command);
            parent::addCommand_1($command);
        }
    }
    public function removeCommand_1(dynamic $command): void {
        $this->commandStack->removeElement_1($command);
        parent::removeCommand_1($command);
    }
    public function removeAllCommands_0(): void {
        $size = $this->commandStack->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            parent::removeCommand_1($this->commandStack->pop_0());
        }
    }
    public function setCommandListener_1(dynamic $l): void {
        parent::setCommandListener_1($l);
        $this->commandListener = $l;
    }
    public function getCustomCommandListener_0(): dynamic {
        return $this->commandListener;
    }
    public function isPaused_0(): bool {
        return $this->paused;
    }
    public function removePauseCommand_0(): void {
        $this->removeCommand_1(\org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0()->PAUSE_COMMAND);
    }
    public function pause_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->canvasStrings->PAUSE);
        $this->removePauseCommand_0();
        $this->addCommand_1(\org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0()->RESUME_COMMAND);
        $this->setPaused_1(true);
    }
    public function unPause_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->canvasStrings->UN_PAUSE);
        $this->removeCommand_1(\org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0()->RESUME_COMMAND);
        $this->addCommand_1(\org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0()->PAUSE_COMMAND);
        $this->setPaused_1(false);
    }
    public function process_0(): void {
        $this->displayInfo->process_0();
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function draw_1_Graphics(dynamic $graphics): void {
    }
    public function hasChild_1(dynamic $displayable): bool {
        return $this->childNameList->contains_1($displayable->name);
    }
    public function destroy_0(): void {
        $this->logUtil->putF_3('Destroyed MyCanvas', $this, 'destroy');
    }
    public function setPaused_1(bool $isPaused): void {
        $this->paused = $isPaused;
    }
    public function keyPressedByDevice_2(int $keyCode, int $deviceId): void {
    }
    public function keyRepeatedByDevice_2(int $keyCode, int $deviceId): void {
    }
    public function keyReleasedByDevice_2(int $keyCode, int $deviceId): void {
    }
    public function pointerDragged_2(int $x, int $y): void {
        $this->touchME->pointerDragged_2($x, $y);
    }
    public function pointerPressed_2(int $x, int $y): void {
        $this->touchME->pointerPressed_2($x, $y);
    }
    public function pointerReleased_2(int $x, int $y): void {
        $this->touchME->pointerReleased_2($x, $y);
    }
    public function nextSong_3(dynamic $nextSongSound, int $leftVolume, int $rightVolume): void {
    }
    public function draw_1_GL(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'draw_1'))->invoke($this, $a1);
    }
    public function draw_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'Graphics') || $a1 === null)) {
            $this->draw_1_Graphics($a1); return;
        }
        $this->draw_1_GL($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_MyCanvas(): void {
    \org\allbinary\graphics\displayable\MyCanvas::jclinit();
}

