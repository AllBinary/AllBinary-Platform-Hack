// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class DemoGameMidlet extends \org\allbinary\game\midlet\GameMidlet {
    public static bool $jci_DemoGameMidlet = false;

    public static function jclinit(): void {
        if (self::$jci_DemoGameMidlet) {
            return;
        }
        self::$jci_DemoGameMidlet = true;
    }

    public function initFields_DemoGameMidlet(): this {
        return $this;
    }
    public function jinit_DemoGameMidlet_1(dynamic $clientInformationFactory): this {
        $this->jinit_GameMidlet_1($clientInformationFactory);
        $this->initFields_DemoGameMidlet();
        return $this;
    }
    public function isContinue_0(): bool {
        $hashtable = $this->getStartStateHashtable_0();
        if ((($hashtable !== null) && ($hashtable->size_0() > 0))) {
            return true;
        } else {
            return false;
        }
    }
    public function getHighestLevel_0(): int {
        return 1;
    }
    public function createDemoGameCanvasRunnableInterface_0(): dynamic {
        $this->logUtil->putF_3($this->commonStrings->NOT_IMPLEMENTED, $this, $this->commonStrings->CREATE);
        return \org\allbinary\game\displayable\canvas\NullGameCanvasRunnable::$NULL_GAME_CANVAS_RUNNABLE;
    }
    public function createGameCanvasRunnable_1(dynamic $allBinaryGameLayerManager): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function createGameCanvasRunnableInterface_0(): dynamic {
        return $this->createGameCanvasRunnable_1($this->createGameLayerManager_0());
    }
    public function demoSetup_0(): void {
    }
    public function postDemoSetup_0(): void {
    }
    public function setDemo_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, 'setDemo');
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $progressCanvas->start_0();
        \org\allbinary\thread\PrimaryThreadPool::getInstance_0()->runTask_1((new \org\allbinary\game\midlet\DemoRunnable())->jinit_DemoRunnable_1($this));
    }
    public function createGame_0(): void {
        $CREATE_GAME = 'createGame';
        $this->logUtil->putF_3($this->commonStrings->START, $this, $CREATE_GAME);
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $progressCanvas->start_0();
        $hashtable = $this->getStartStateHashtable_0();
        $this->setStartStateHashtable_1(\org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE);
        \org\allbinary\thread\PrimaryThreadPool::getInstance_0()->runTask_1((new \org\allbinary\game\midlet\CreateGameRunnable())->jinit_CreateGameRunnable_2($this, $hashtable));
        $this->logUtil->putF_3($this->commonStrings->END, $this, $CREATE_GAME);
    }
    public function isReady_0(): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoGameMidlet(): void {
    \org\allbinary\game\midlet\DemoGameMidlet::jclinit();
}

