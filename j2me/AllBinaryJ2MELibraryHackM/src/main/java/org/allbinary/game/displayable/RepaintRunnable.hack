// Generated Code Do Not Modify
namespace org\allbinary\game\displayable;

class RepaintRunnable extends \org\allbinary\thread\ARunnable {
    public dynamic $canvas = null;
    public static bool $jci_RepaintRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_RepaintRunnable) {
            return;
        }
        self::$jci_RepaintRunnable = true;
    }

    public function initFields_RepaintRunnable(): this {
        return $this;
    }
    public function jinit_RepaintRunnable_1(dynamic $canvas): this {
        $this->jinit_ARunnable_0();
        $this->initFields_RepaintRunnable();
        $this->canvas = $canvas;
        return $this;
    }
    public function run_0(): void {
        try {
            $this->canvas->repaint_0();
            \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->process_0();
        } catch (\Throwable $jxN74554) {
            $jcN74554 = \JR::caught($jxN74554);
            if (($jcN74554 is \java\lang\Exception)) {
                $e = $jcN74554;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN74554;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_RepaintRunnable(): void {
    \org\allbinary\game\displayable\RepaintRunnable::jclinit();
}

