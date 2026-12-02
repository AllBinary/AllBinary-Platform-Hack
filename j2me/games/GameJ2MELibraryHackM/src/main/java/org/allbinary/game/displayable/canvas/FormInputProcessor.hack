// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class FormInputProcessor extends \org\allbinary\game\input\InputProcessor {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $gameKeyEventFactory = null;
    public dynamic $downKeyEventHandler = null;
    public dynamic $upGameKeyEventHandler = null;
    public dynamic $inputFactory = null;
    public dynamic $platformKeyFactory = null;
    public dynamic $allBinaryGameCanvas = null;
    public static bool $jci_FormInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_FormInputProcessor) {
            return;
        }
        self::$jci_FormInputProcessor = true;
    }

    public function initFields_FormInputProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->gameKeyEventFactory = \org\allbinary\game\input\event\GameKeyEventFactory::getInstance_0();
        $this->downKeyEventHandler = \org\allbinary\game\input\event\DownKeyEventHandler::getInstance_0();
        $this->upGameKeyEventHandler = \org\allbinary\game\input\event\UpGameKeyEventHandler::getInstance_0();
        $this->inputFactory = \org\allbinary\game\input\InputFactory::getInstance_0();
        $this->platformKeyFactory = \org\allbinary\game\input\PlatformKeyFactory::getInstance_0();
        return $this;
    }
    public function jinit_FormInputProcessor_1(dynamic $allBinaryGameCanvas): this {
        $this->jinit_InputProcessor_0();
        $this->initFields_FormInputProcessor();
        $this->allBinaryGameCanvas = $allBinaryGameCanvas;
        return $this;
    }
    public function keyPressedByDevice_2(int $keyCode, int $deviceId): void {
        try {
            \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->inputFactory->KEY_CODE_LABEL)->appendint_1($keyCode)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1($this->inputFactory->DEVICE_ID_LABEL)->appendint_1($deviceId)->toString_0(), $this, $this->gameInputStrings->KEY_PRESSED);
            $input = $this->inputFactory->getInstanceById_1($keyCode);
            $gameKeyEvent = $this->gameKeyEventFactory->getInstanceForInput_2($this->allBinaryGameCanvas, $input);
            $this->downKeyEventHandler->fireEventForGameKeyEvent_1($gameKeyEvent);
        } catch (\Throwable $jxN83895) {
            $jcN83895 = \JR::caught($jxN83895);
            if (($jcN83895 is \java\lang\Exception)) {
                $e = $jcN83895;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->gameInputStrings->ADD_KEY_EVENT, $e);
            } else {
                throw $jxN83895;
            }
        }
    }
    public function keyReleasedByDevice_3(dynamic $canvas, int $keyCode, int $deviceId): void {
        try {
            $input = $this->inputFactory->getInstanceById_1($keyCode);
            if ($this->platformKeyFactory->isEnter_1($input)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->inputFactory->KEY_CODE_LABEL)->appendint_1($keyCode)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1($this->inputFactory->DEVICE_ID_LABEL)->appendint_1($deviceId)->toString_0(), $this, $this->gameInputStrings->KEY_RELEASED);
                $gameKey = \org\allbinary\game\input\GameKeyFactory::getInstance_0()->KEY_NUM0;
                $gameKeyEventSourceInterface = $canvas;
                $gameKeyEvent = $this->gameKeyEventFactory->getInstanceForInput_2($gameKeyEventSourceInterface, $gameKey);
                $this->upGameKeyEventHandler->fireEvent_1($gameKeyEvent);
                $this->upGameKeyEventHandler->getInstanceForDevice_1($deviceId)->fireEvent_1($gameKeyEvent);
            }
        } catch (\Throwable $jxN84463) {
            $jcN84463 = \JR::caught($jxN84463);
            if (($jcN84463 is \java\lang\Exception)) {
                $e = $jcN84463;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->gameInputStrings->ADD_KEY_EVENT, $e);
            } else {
                throw $jxN84463;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_FormInputProcessor(): void {
    \org\allbinary\game\displayable\canvas\FormInputProcessor::jclinit();
}

