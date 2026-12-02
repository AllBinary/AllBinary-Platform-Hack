// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GameCanvasRunnable extends \org\allbinary\game\displayable\canvas\GameRunnable {
    public dynamic $logUtil = null;
    public dynamic $gameTickDisplayInfoSingleton = null;
    public dynamic $allBinaryGameCanvas = null;
    public dynamic $gameTickTimeDelayHelper = null;
    public static bool $jci_GameCanvasRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_GameCanvasRunnable) {
            return;
        }
        self::$jci_GameCanvasRunnable = true;
    }

    public function initFields_GameCanvasRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->gameTickDisplayInfoSingleton = \org\allbinary\graphics\displayable\GameTickDisplayInfoSingleton::getInstance_0();
        $this->gameTickTimeDelayHelper = \org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0();
        return $this;
    }
    public function jinit_GameCanvasRunnable_1(dynamic $allBinaryGameCanvas): this {
        $this->jinit_GameRunnable_0();
        $this->initFields_GameCanvasRunnable();
        $this->allBinaryGameCanvas = $allBinaryGameCanvas;
        return $this;
    }
    public function run_0(): void {
        try {
            $this->allBinaryGameCanvas->getLoopTimeHelperP_0()->setStartTime_1($this->gameTickTimeDelayHelper->setStartTime_0());
            $this->gameTickDisplayInfoSingleton->update_0();
            $this->allBinaryGameCanvas->processGame_0();
        } catch (\Throwable $jxN81668) {
            $jcN81668 = \JR::caught($jxN81668);
            if (($jcN81668 is \java\lang\Exception)) {
                $e = $jcN81668;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN81668;
            }
        }
    }
    public function processLoopSleep_0(): void {
        $this->allBinaryGameCanvas->processLoopSleep_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameCanvasRunnable(): void {
    \org\allbinary\game\displayable\canvas\GameCanvasRunnable::jclinit();
}

