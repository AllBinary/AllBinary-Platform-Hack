// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class SaveHighScoreRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $progressCanvas = null;
    public bool $isLast = false;
    public dynamic $textBox = null;
    public static bool $jci_SaveHighScoreRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_SaveHighScoreRunnable) {
            return;
        }
        self::$jci_SaveHighScoreRunnable = true;
    }

    public function initFields_SaveHighScoreRunnable(): this {
        $this->progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        return $this;
    }
    public function jinit_SaveHighScoreRunnable_2(bool $isLast, dynamic $textBox): this {
        $this->jinit_Object_0();
        $this->initFields_SaveHighScoreRunnable();
        $this->isLast = $isLast;
        $this->textBox = $textBox;
        return $this;
    }
    public function run_0(): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            if ($this->isLast) {
                $this->textBox->submit_0();
            } else {
                $this->textBox->saveHighScore_0();
            }
        } catch (\Throwable $jxN82653) {
            $jcN82653 = \JR::caught($jxN82653);
            if (($jcN82653 is \java\lang\Exception)) {
                $e = $jcN82653;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil->put_4($commonStrings->EXCEPTION, $this, 'run', $e);
            $this->progressCanvas->end_0();
            } else {
                throw $jxN82653;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SaveHighScoreRunnable(): void {
    \org\allbinary\game\displayable\canvas\SaveHighScoreRunnable::jclinit();
}

