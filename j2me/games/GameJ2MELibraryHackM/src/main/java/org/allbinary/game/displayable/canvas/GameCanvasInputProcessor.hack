// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GameCanvasInputProcessor extends \org\allbinary\game\input\InputProcessor {
    public dynamic $logUtil = null;
    public dynamic $allBinaryGameCanvas = null;
    public dynamic $downGameKeyEventHandler = null;
    public dynamic $upGameKeyEventHandler = null;
    public dynamic $downKeyEventHandler = null;
    public dynamic $smallIntegerSingletonFactory = null;
    public dynamic $inputToGameKeyMapping = null;
    public dynamic $NONE = null;
    public dynamic $gameKeyEventFactory = null;
    public static bool $jci_GameCanvasInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_GameCanvasInputProcessor) {
            return;
        }
        self::$jci_GameCanvasInputProcessor = true;
    }

    public function initFields_GameCanvasInputProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->downGameKeyEventHandler = \org\allbinary\game\input\event\DownGameKeyEventHandler::getInstance_0();
        $this->upGameKeyEventHandler = \org\allbinary\game\input\event\UpGameKeyEventHandler::getInstance_0();
        $this->downKeyEventHandler = \org\allbinary\game\input\event\DownKeyEventHandler::getInstance_0();
        $this->smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
        $this->inputToGameKeyMapping = \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0();
        $this->NONE = \org\allbinary\game\input\GameKeyFactory::getInstance_0()->NONE;
        $this->gameKeyEventFactory = \org\allbinary\game\input\event\GameKeyEventFactory::getInstance_0();
        return $this;
    }
    public function jinit_GameCanvasInputProcessor_1(dynamic $allBinaryGameCanvas): this {
        $this->jinit_InputProcessor_0();
        $this->initFields_GameCanvasInputProcessor();
        $this->allBinaryGameCanvas = $allBinaryGameCanvas;
        $this->inputToGameKeyMapping->init_1($this->allBinaryGameCanvas);
        return $this;
    }
    public function keyPressedByDevice_2(int $keyCode, int $deviceId): void {
        try {
            $gameKey = $this->inputToGameKeyMapping->getInstanceForCanvas_2($this->allBinaryGameCanvas, $keyCode);
            if (($gameKey !== $this->NONE)) {
                $gameKeyEvent = $this->gameKeyEventFactory->getInstanceForInput_2($this->allBinaryGameCanvas, $gameKey);
                $this->downGameKeyEventHandler->fireEvent_1($gameKeyEvent);
                $this->downGameKeyEventHandler->getInstanceForDevice_1($deviceId)->fireEvent_1($gameKeyEvent);
            } else {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->gameInputStrings->NO_KEY)->appendint_1($keyCode)->toString_0(), $this, $this->gameInputStrings->ADD_KEY_EVENT);
            }
            $keyCodeAsInteger = $this->smallIntegerSingletonFactory->getAtNoThrow_1($keyCode);
            $this->downKeyEventHandler->fireEventI_1($keyCodeAsInteger);
            $this->downKeyEventHandler->getInstanceForDevice_1($deviceId)->fireEventI_1($keyCodeAsInteger);
        } catch (\Throwable $jxN83865) {
            $jcN83865 = \JR::caught($jxN83865);
            if (($jcN83865 is \java\lang\Exception)) {
                $e = $jcN83865;
            $this->logUtil->put_4('Key Event Error', $this, $this->gameInputStrings->ADD_KEY_EVENT, $e);
            } else {
                throw $jxN83865;
            }
        }
    }
    public function keyReleasedByDevice_3(dynamic $canvas, int $keyCode, int $deviceId): void {
        $this->removeGameKeyEvent_4($canvas, $keyCode, $deviceId, false);
    }
    public function removeGameKeyEvent_4(dynamic $canvas, int $keyCode, int $deviceId, bool $repeated): void {
        try {
            $gameKey = $this->inputToGameKeyMapping->getInstanceForCanvas_2($canvas, $keyCode);
            if (($gameKey !== $this->NONE)) {
                $gameKeyEventSourceInterface = $canvas;
                $gameKeyEvent = $this->gameKeyEventFactory->getInstanceForInput_2($gameKeyEventSourceInterface, $gameKey);
                $this->upGameKeyEventHandler->fireEvent_1($gameKeyEvent);
                $this->upGameKeyEventHandler->getInstanceForDevice_1($deviceId)->fireEvent_1($gameKeyEvent);
            } else {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->gameInputStrings->NO_KEY)->appendint_1($keyCode)->toString_0(), $this, $this->gameInputStrings->REMOVE_KEY_EVENT);
            }
        } catch (\Throwable $jxN84756) {
            $jcN84756 = \JR::caught($jxN84756);
            if (($jcN84756 is \java\lang\Exception)) {
                $e = $jcN84756;
            $this->logUtil->put_4('Key Event Error', $this, $this->gameInputStrings->REMOVE_KEY_EVENT, $e);
            } else {
                throw $jxN84756;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameCanvasInputProcessor(): void {
    \org\allbinary\game\displayable\canvas\GameCanvasInputProcessor::jclinit();
}

