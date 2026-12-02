// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class RunnableCanvasRefreshHelper extends \org\allbinary\canvas\Processor {
    public dynamic $runnableCanvas = null;
    public static bool $jci_RunnableCanvasRefreshHelper = false;

    public static function jclinit(): void {
        if (self::$jci_RunnableCanvasRefreshHelper) {
            return;
        }
        self::$jci_RunnableCanvasRefreshHelper = true;
    }

    public function initFields_RunnableCanvasRefreshHelper(): this {
        return $this;
    }
    public function jinit_RunnableCanvasRefreshHelper_1(dynamic $runnableCanvas): this {
        $this->jinit_Processor_0();
        $this->initFields_RunnableCanvasRefreshHelper();
        $this->runnableCanvas = $runnableCanvas;
        return $this;
    }
    public function process_0(): void {
        $this->runnableCanvas->repaint_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RunnableCanvasRefreshHelper(): void {
    \org\allbinary\canvas\RunnableCanvasRefreshHelper::jclinit();
}

