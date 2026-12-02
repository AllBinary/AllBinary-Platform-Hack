// Generated Code Do Not Modify
namespace org\allbinary\game\score\displayable;

class HighScoresCanvas extends \org\allbinary\game\displayable\canvas\GameCommandCanvas implements \org\allbinary\game\score\HighScoresResultsListener {
    public dynamic $paintable = null;
    public dynamic $highScoreCommandsFactory = null;
    public dynamic $waitPaintable = null;
    public dynamic $highScoresPaintable = null;
    public dynamic $highScoresFactoryInterface = null;
    public dynamic $colorFillPaintable = null;
    public dynamic $highScoresHelper = null;
    public dynamic $gameInfo = null;
    public dynamic $highScoresCanvasInputProcessor = null;
    public dynamic $currentCommand = null;
    public bool $hasPainted = false;
    public static bool $jci_HighScoresCanvas = false;
    public static dynamic $NAME = 'HighScoresCanvas';

    public static function jclinit(): void {
        if (self::$jci_HighScoresCanvas) {
            return;
        }
        self::$jci_HighScoresCanvas = true;
    }

    public function initFields_HighScoresCanvas(): this {
        $this->paintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->highScoreCommandsFactory = \org\allbinary\game\score\HighScoreCommandsFactory::getInstance_0();
        $this->waitPaintable = (new \org\allbinary\graphics\paint\SimpleTextPaintable())->jinit_SimpleTextPaintable_2($this->commonStrings->PLEASE_WAIT_FOR_SERVER, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE);
        $this->highScoresHelper = (new \org\allbinary\game\score\HighScoresHelperBase())->jinit_HighScoresHelperBase_0();
        $this->currentCommand = $this->highScoreCommandsFactory->HIGH_SCORE_COMMANDS->a[0];
        $this->hasPainted = false;
        return $this;
    }
    public function jinit_HighScoresCanvas_6(dynamic $commandListener, dynamic $allBinaryGameLayerManager, dynamic $gameInfo, dynamic $paintable, dynamic $highScoresFactoryInterface, dynamic $highScoresCanvasInputProcessorFactoryInterface): this {
        $this->jinit_GameCommandCanvas_4($commandListener, self::$NAME, $allBinaryGameLayerManager->getBackgroundBasicColor_0(), $allBinaryGameLayerManager->getForegroundBasicColor_0());
        $this->initFields_HighScoresCanvas();
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        $this->highScoresPaintable = $paintable;
        $this->highScoresFactoryInterface = $highScoresFactoryInterface;
        $this->highScoresCanvasInputProcessor = $highScoresCanvasInputProcessorFactoryInterface->getInstance_1($this);
        $this->gameInfo = $gameInfo;
        $this->waitPaintable->setBasicColorP_1($allBinaryGameLayerManager->getForegroundBasicColor_0());
        $this->getHighScoresPaintable_0()->setBasicColorP_1($allBinaryGameLayerManager->getForegroundBasicColor_0());
        $this->colorFillPaintable = \org\allbinary\game\paint\ColorFillPaintableFactory::getInstance_0()->getInstance_2($allBinaryGameLayerManager->getBackgroundBasicColor_0(), false);
        if ((\JR::alen($this->highScoresHelper->getHighScoresArray_0()) == \JR::alen(\org\allbinary\game\score\NoHighScoresFactory::getInstance_0()->NO_HIGH_SCORES))) {
            $this->setPaintable_1($this->waitPaintable);
        } else {
            $this->logUtil->putF_3('Show HighScores that are already loaded', $this, $this->commonStrings->CONSTRUCTOR);
            $this->updateCommand_1($this->currentCommand);
            $this->setPaintable_1($this->getHighScoresPaintable_0());
        }
        \org\allbinary\thread\SecondaryThreadPool::getInstance_0()->runTask_1((new \org\allbinary\game\score\displayable\HighScoreRunnable())->jinit_HighScoreRunnable_1($this));
        return $this;
    }
    public function initCommands_1(dynamic $cmdListener): void {
        $this->removeAllCommands_0();
        $this->addCommand_1(\org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->CLOSE_AND_SHOW_GAME_CANVAS);
        $this->setCommandListener_1($cmdListener);
    }
    public function open_0(): void {
        parent::open_0();
        $this->highScoresCanvasInputProcessor->open_0();
    }
    public function close_0(): void {
        parent::close_0();
        $this->highScoresCanvasInputProcessor->close_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->colorFillPaintable->paint_1($graphics);
        $this->paintable->paint_1($graphics);
        if (($this->waitPaintable !== $this->paintable)) {
            $this->highScoresCanvasInputProcessor->paint_1($graphics);
        }
        parent::paint_1($graphics);
        $this->hasPainted = true;
    }
    public function executeUpdate_0(): void {
        try {
            $this->highScoresFactoryInterface->fetchHighScores_2($this->getGameInfo_0(), $this);
        } catch (\Throwable $jxN85936) {
            $jcN85936 = \JR::caught($jxN85936);
            if (($jcN85936 is \java\lang\Exception)) {
                $e = $jcN85936;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->UPDATE, $e);
            } else {
                throw $jxN85936;
            }
        }
    }
    public function getHighScoresPaintable_0(): dynamic {
        return $this->highScoresPaintable;
    }
    public function setHighScoresArray_1(dynamic $highScoresArray): void {
        try {
            if (($highScoresArray !== null)) {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonStrings->START)->appendint_1(\JR::alen($highScoresArray))->toString_0(), $this, 'setHighScoresArray');
            } else {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'setHighScoresArray');
            }
            $this->highScoresHelper->setHighScoresArray_1($highScoresArray);
            $this->updateCommand_1($this->currentCommand);
            $this->setPaintable_1($this->getHighScoresPaintable_0());
        } catch (\Throwable $jxN86165) {
            $jcN86165 = \JR::caught($jxN86165);
            if (($jcN86165 is \java\lang\Exception)) {
                $e = $jcN86165;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->UPDATE, $e);
            } else {
                throw $jxN86165;
            }
        }
    }
    public function updateCommand_1(dynamic $command): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonStrings->START)->append_1(\JV::toString_1($this->stringUtil, $command))->toString_0(), $this, $this->commonStrings->UPDATE);
        $gameCommandsFactory = \org\allbinary\game\commands\GameCommandsFactory::getInstance_0();
        if ($this->highScoreCommandsFactory->isHighScoreCommand_1($command)) {
            $index = $this->highScoreCommandsFactory->getIndex_1($command);
            $nextIndex = \JR::i32($index + 1);
            $highScoresArray = $this->highScoresHelper->getHighScoresArray_0();
            if (($nextIndex >= \JR::alen($highScoresArray))) {
                $nextIndex = 0;
            }
            if ((\JR::alen($highScoresArray) > 0)) {
                $this->getHighScoresPaintable_0()->setHighScores_1($highScoresArray->a[$index]);
            } else {
                $this->getHighScoresPaintable_0()->setHighScores_1(\org\allbinary\game\score\NullHighScoresSingletonFactory::getInstance_0());
            }
            if (($index != $nextIndex)) {
                $this->removeAllCommands_0();
                $this->addCommand_1($gameCommandsFactory->CLOSE_AND_SHOW_GAME_CANVAS);
                $this->addCommand_1($this->highScoreCommandsFactory->HIGH_SCORE_COMMANDS->a[$nextIndex]);
            }
        }
        $this->currentCommand = $command;
        $this->close_0();
        parent::initMenu_0();
        $this->open_0();
        $this->repaintBehavior->onChangeRepaint_1($this);
    }
    public function getGameInfo_0(): dynamic {
        return $this->gameInfo;
    }
    public function setPaintable_1(dynamic $paintable): void {
        $this->paintable = $paintable;
        $this->repaintBehavior->onChangeRepaint_1($this);
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoresCanvas(): void {
    \org\allbinary\game\score\displayable\HighScoresCanvas::jclinit();
}

