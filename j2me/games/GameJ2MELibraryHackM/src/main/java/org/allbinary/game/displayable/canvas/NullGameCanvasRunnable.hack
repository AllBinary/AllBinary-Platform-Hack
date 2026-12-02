// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class NullGameCanvasRunnable extends \java\lang\Object_ implements \org\allbinary\game\displayable\canvas\GameCanvasRunnableInterface {
    public dynamic $gameStateFactory = null;
    public static bool $jci_NullGameCanvasRunnable = false;
    public static dynamic $NULL_GAME_CANVAS_RUNNABLE = null;

    public static function jclinit(): void {
        if (self::$jci_NullGameCanvasRunnable) {
            return;
        }
        self::$jci_NullGameCanvasRunnable = true;
        self::$NULL_GAME_CANVAS_RUNNABLE = (new \org\allbinary\game\displayable\canvas\NullGameCanvasRunnable())->jinit_NullGameCanvasRunnable_0();
    }

    public function initFields_NullGameCanvasRunnable(): this {
        $this->gameStateFactory = \org\allbinary\game\state\GameStateFactory::getInstance_0();
        return $this;
    }

    public function jinit_NullGameCanvasRunnable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullGameCanvasRunnable();
        return $this;
    }
    public function getTitle_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function isInitialized_0(): bool {
        return false;
    }
    public function isPaused_0(): bool {
        return false;
    }
    public function unPause_0(): void {
    }
    public function pause_0(): void {
    }
    public function isHighScoreSubmitted_0(): bool {
        return false;
    }
    public function setHighScoreSubmitted_1(bool $highScoreSubmitted): void {
    }
    public function processGameOver_0(): void {
    }
    public function isGameOver_0(): bool {
        return false;
    }
    public function initCommands_1(dynamic $cmdListener): void {
    }
    public function getCurrentStateHashtable_0(): dynamic {
        return \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }
    public function getLoadStateHashtable_0(): dynamic {
        return \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }
    public function setLoadStateHashtable_1(dynamic $hashtable): void {
    }
    public function getType_0(): int {
        return -1;
    }
    public function setGameState_1(dynamic $gameState): void {
    }
    public function getGameState_0(): dynamic {
        return $this->gameStateFactory->NO_GAME_STATE;
    }
    public function itemStateChanged_1(dynamic $item): void {
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
    public function isRunning_0(): bool {
        return false;
    }
    public function setRunning_1(bool $isRunning): void {
    }
    public function setThread_1(dynamic $thread): void {
    }
    public function run_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullGameCanvasRunnable(): void {
    \org\allbinary\game\displayable\canvas\NullGameCanvasRunnable::jclinit();
}

