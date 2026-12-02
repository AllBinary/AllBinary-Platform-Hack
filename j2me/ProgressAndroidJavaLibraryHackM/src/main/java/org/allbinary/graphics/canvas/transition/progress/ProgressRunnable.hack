// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class ProgressRunnable extends \org\allbinary\thread\ARunnable {
    public dynamic $midletActivity = null;
    public dynamic $progressCanvas = null;
    public static bool $jci_ProgressRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_ProgressRunnable) {
            return;
        }
        self::$jci_ProgressRunnable = true;
    }

    public function initFields_ProgressRunnable(): this {
        return $this;
    }
    public function jinit_ProgressRunnable_2(dynamic $midletActivity, dynamic $progressCanvas): this {
        $this->jinit_ARunnable_0();
        $this->initFields_ProgressRunnable();
        $midletActivity2 = $midletActivity;
        $this->midletActivity = $midletActivity2;
        $this->progressCanvas = $progressCanvas;
        return $this;
    }
    public function run_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ProgressRunnable(): void {
    \org\allbinary\graphics\canvas\transition\progress\ProgressRunnable::jclinit();
}

