// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GameCanvasPauseRunnable extends \org\allbinary\game\displayable\canvas\GameRunnable {
    public dynamic $logUtil = null;
    public dynamic $allBinaryGameCanvas = null;
    public static bool $jci_GameCanvasPauseRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_GameCanvasPauseRunnable) {
            return;
        }
        self::$jci_GameCanvasPauseRunnable = true;
    }

    public function initFields_GameCanvasPauseRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_GameCanvasPauseRunnable_1(dynamic $allBinaryGameCanvas): this {
        $this->jinit_GameRunnable_0();
        $this->initFields_GameCanvasPauseRunnable();
        $this->allBinaryGameCanvas = $allBinaryGameCanvas;
        return $this;
    }
    public function run_0(): void {
    }
    public function processLoopSleep_0(): void {
        try {
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            $isOpenGL = $features->isDefault_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL);
            if ($isOpenGL) {
                $this->allBinaryGameCanvas->processSleep_0();
            }
        } catch (\Throwable $jxN81825) {
            $jcN81825 = \JR::caught($jxN81825);
            if (($jcN81825 is \java\lang\Exception)) {
                $e = $jcN81825;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN81825;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameCanvasPauseRunnable(): void {
    \org\allbinary\game\displayable\canvas\GameCanvasPauseRunnable::jclinit();
}

