// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class NullGameCanvas extends \org\allbinary\game\displayable\canvas\AllBinaryGameCanvas {
    public bool $runningNull = false;
    public static bool $jci_NullGameCanvas = false;
    public static dynamic $instance = null;
    public static dynamic $NO_GAME = 'No Background Game';
    public static int $TYPE = 1;

    public static function jclinit(): void {
        if (self::$jci_NullGameCanvas) {
            return;
        }
        self::$jci_NullGameCanvas = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_NullGameCanvas(): this {
        $this->runningNull = true;
        return $this;
    }
    public static function createNull_0(): dynamic {
        try {
            return (new \org\allbinary\game\displayable\canvas\NullGameCanvas())->jinit_NullGameCanvas_1(\org\allbinary\game\layer\AllBinaryGameLayerManager::getNullInstance_0());
        } catch (\Throwable $jxN83554) {
            $jcN83554 = \JR::caught($jxN83554);
            if (($jcN83554 is \java\lang\Exception)) {
                $e = $jcN83554;
            \org\allbinary\logic\communication\log\LogUtil::getInstance_0()->put_4(\org\allbinary\string\CommonStrings::getInstance_0()->EXCEPTION, 'NullGameCanvas', \org\allbinary\string\CommonStrings::getInstance_0()->GET_INSTANCE, $e);
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            } else {
                throw $jxN83554;
            }
        }
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = \org\allbinary\game\displayable\canvas\NullGameCanvas::createNull_0();
        }
        return self::$instance;
    }
    public static function createCanvas_1(dynamic $gameLayerManager): dynamic {
        $nullGameCanvas = (new \org\allbinary\game\displayable\canvas\NullGameCanvas())->jinit_NullGameCanvas_1($gameLayerManager);
        $nullGameCanvas->setInitialized_1(true);
        $nullGameCanvas->setTitle_1(self::$NO_GAME);
        return $nullGameCanvas;
    }
    public function jinit_NullGameCanvas_1(dynamic $gameLayerManager): this {
        $this->jinit_AllBinaryGameCanvas_5(\javax\microedition\lcdui\NullCommandListener::$NULL_COMMAND_LISTENER, $gameLayerManager, \org\allbinary\game\score\NoHighScoresFactory::getInstance_0(), \org\allbinary\game\init\BasicBuildGameInitializerFactory::$NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, false);
        $this->initFields_NullGameCanvas();
        parent::setWait_1(1200);
        return $this;
    }
    public function isGameOver_0(): bool {
        return false;
    }
    public function setRunning_1(bool $running): void {
        $this->runningNull = $running;
    }
    public function isRunning_0(): bool {
        return $this->runningNull;
    }
    public function pause_0(): void {
        $this->setPaused_1(true);
    }
    public function unPause_0(): void {
        $this->setPaused_1(false);
    }
    public function initCommands_1(dynamic $cmdListener): void {
        $this->removeAllCommands_0();
        $this->setCommandListener_1($cmdListener);
    }
    public function buildGameInit_1(bool $isProgress): void {
    }
    public function draw_1_Graphics(dynamic $graphics): void {
    }
    public function run_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START_RUNNABLE, $this, $this->commonStrings->RUN);
            $this->logUtil->putF_3($this->commonStrings->END_RUNNABLE, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN84976) {
            $jcN84976 = \JR::caught($jxN84976);
            if (($jcN84976 is \java\lang\Exception)) {
                $e = $jcN84976;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN84976;
            }
        }
    }
    public function getType_0(): int {
        return self::$TYPE;
    }
    public function draw_1_GL(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'draw_1_GL'))->invoke($this, $a1);
    }
    public function draw_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'Graphics') || $a1 === null)) {
            $this->draw_1_Graphics($a1); return;
        }
        $this->draw_1_GL($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullGameCanvas(): void {
    \org\allbinary\game\displayable\canvas\NullGameCanvas::jclinit();
}

