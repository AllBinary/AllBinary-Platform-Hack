// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class CreateGameRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $demoGameMidlet = null;
    public dynamic $hashtable = null;
    public dynamic $startGameMidletEvent = null;
    public static bool $jci_CreateGameRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_CreateGameRunnable) {
            return;
        }
        self::$jci_CreateGameRunnable = true;
    }

    public function initFields_CreateGameRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_CreateGameRunnable_2(dynamic $demoGameMidlet, dynamic $hashtable): this {
        $this->jinit_Object_0();
        $this->initFields_CreateGameRunnable();
        $this->demoGameMidlet = $demoGameMidlet;
        $this->hashtable = $hashtable;
        $this->startGameMidletEvent = (new \org\allbinary\game\midlet\DemoGameMidletEvent())->jinit_DemoGameMidletEvent_2($this, \org\allbinary\game\midlet\DemoGameMidletStateFactory::getInstance_0()->START_GAME);
        return $this;
    }
    public function run_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START_RUNNABLE, $this, $this->commonStrings->RUN);
            $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
            $this->demoGameMidlet->commandAction_2(\org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0()->SET_DISPLAYABLE, $progressCanvas);
            $this->demoGameMidlet->stopGameCanvasRunnableInterface_0();
            $this->demoGameMidlet->setGameCanvasRunnableInterface_1($this->demoGameMidlet->createGameCanvasRunnableInterface_0());
            $this->demoGameMidlet->getGameCanvasRunnableInterface_0()->setLoadStateHashtable_1($this->hashtable);
            $this->demoGameMidlet->startGameCanvasRunnableInterface_0();
            \org\allbinary\game\midlet\DemoGameMidletEventHandler::getInstance_0()->fireEvent_1($this->startGameMidletEvent);
            $this->logUtil->putF_3($this->commonStrings->END_RUNNABLE, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN84071) {
            $jcN84071 = \JR::caught($jxN84071);
            if (($jcN84071 is \java\lang\Exception)) {
                $e = $jcN84071;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN84071;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CreateGameRunnable(): void {
    \org\allbinary\game\midlet\CreateGameRunnable::jclinit();
}

