// Generated Code Do Not Modify
namespace org\allbinary\game\score\displayable;

class HighScoreRunnable extends \org\allbinary\thread\ARunnable {
    public dynamic $highScoresCanvas = null;
    public static bool $jci_HighScoreRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_HighScoreRunnable) {
            return;
        }
        self::$jci_HighScoreRunnable = true;
    }

    public function initFields_HighScoreRunnable(): this {
        return $this;
    }
    public function jinit_HighScoreRunnable_1(dynamic $highScoresCanvas): this {
        $this->jinit_ARunnable_0();
        $this->initFields_HighScoreRunnable();
        $this->highScoresCanvas = $highScoresCanvas;
        return $this;
    }
    public function run_0(): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $highScoresCanvas = $this->highScoresCanvas;
        try {
            $isHTML = \org\allbinary\J2MEUtil::isHTML_0();
            if ((!$isHTML)) {
                while ((!$highScoresCanvas->hasPainted)) {
                }
                $highScoresCanvas->hasPainted = false;
            }
            $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $systemWrapper = \org\allbinary\logic\ABSystemWrapper::getInstance_0();
            $currentTimeMillis = $systemWrapper->currentTimeMillis_0();
            $logUtil->putF_3($stringMaker->append_1('HighScoresCanvas - Request repaint to be sure: ')->appendlong_1($currentTimeMillis)->toString_0(), $this, $commonStrings->RUN);
            $highScoresCanvas->repaintBehavior->onChangeRepaint_1($highScoresCanvas);
            if ((!$isHTML)) {
                while ((!$highScoresCanvas->hasPainted)) {
                }
            }
            $stringMaker->delete_2(0, $stringMaker->length_0());
            $logUtil->putF_3($stringMaker->append_1('HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ')->appendlong_1($currentTimeMillis)->toString_0(), $this, $commonStrings->RUN);
            $highScoresCanvas->executeUpdate_0();
        } catch (\Throwable $jxN78821) {
            $jcN78821 = \JR::caught($jxN78821);
            if (($jcN78821 is \java\lang\Exception)) {
                $e = $jcN78821;
            $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN78821;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoreRunnable(): void {
    \org\allbinary\game\score\displayable\HighScoreRunnable::jclinit();
}

