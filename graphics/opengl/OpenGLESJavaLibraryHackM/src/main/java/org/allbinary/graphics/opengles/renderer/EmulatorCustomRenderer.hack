// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\renderer;

class EmulatorCustomRenderer extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $renderStrings = null;
    public static bool $jci_EmulatorCustomRenderer = false;

    public static function jclinit(): void {
        if (self::$jci_EmulatorCustomRenderer) {
            return;
        }
        self::$jci_EmulatorCustomRenderer = true;
    }

    public function initFields_EmulatorCustomRenderer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->renderStrings = \org\allbinary\graphics\opengles\renderer\RendererStrings::getInstance_0();
        return $this;
    }

    public function jinit_EmulatorCustomRenderer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EmulatorCustomRenderer();
        return $this;
    }
    public function onSurfaceCreated_2(dynamic $gl, dynamic $eglConfig): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->renderStrings->ON_SURFACE_CREATED);
        $initEmulatorFactory = \org\allbinary\emulator\InitEmulatorFactory::getInstance_0();
        if ((!$initEmulatorFactory->isInitEmulator_0())) {
            try {
                $WAIT_FOR_EMULATOR = 'Waiting on Emulator Initialization';
                while ((!$initEmulatorFactory->isInitEmulator_0())) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3($WAIT_FOR_EMULATOR, $this, $this->renderStrings->ON_SURFACE_CREATED);
                    \java\lang\Thread::sleep_1(180);
                }
            } catch (\Throwable $jxN71321) {
                $jcN71321 = \JR::caught($jxN71321);
                if (($jcN71321 is \java\lang\Exception)) {
                    $e = $jcN71321;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->renderStrings->ON_SURFACE_CREATED, $e);
                } else {
                    throw $jxN71321;
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_EmulatorCustomRenderer(): void {
    \org\allbinary\graphics\opengles\renderer\EmulatorCustomRenderer::jclinit();
}

