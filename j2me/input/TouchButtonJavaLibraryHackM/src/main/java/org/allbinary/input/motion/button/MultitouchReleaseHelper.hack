// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class MultitouchReleaseHelper extends \org\allbinary\input\motion\button\ReleaseHelper {
    public static bool $jci_MultitouchReleaseHelper = false;

    public static function jclinit(): void {
        if (self::$jci_MultitouchReleaseHelper) {
            return;
        }
        self::$jci_MultitouchReleaseHelper = true;
    }

    public function initFields_MultitouchReleaseHelper(): this {
        return $this;
    }
    public function jinit_MultitouchReleaseHelper_1(dynamic $touchButtonRecognizer): this {
        $this->jinit_ReleaseHelper_1($touchButtonRecognizer);
        $this->initFields_MultitouchReleaseHelper();
        return $this;
    }
    public function release_2(dynamic $touchButtonInput, int $deviceId): void {
        $cancelTouchButtonInput = \org\allbinary\input\motion\button\CancelTouchButtonInputFactory::getInstance_0()->getCancel_1($touchButtonInput);
        $nextTouchButtonInput = \JR::nul();
        $gameKeyEvent = \JR::nul();
        $index = \JR::i32($this->touchButtonRecognizer->currentlyPressedTouchButtonSingleton->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $nextTouchButtonInput = $this->touchButtonRecognizer->currentlyPressedTouchButtonSingleton->get_1($index);
            if (($cancelTouchButtonInput === $nextTouchButtonInput)) {
                $gameKeyEvent = $nextTouchButtonInput->getGameKeyEvent_0();
                $this->touchButtonRecognizer->upGameKeyEventHandler->fireEvent_1($gameKeyEvent);
                $this->touchButtonRecognizer->upGameKeyEventHandler->getInstanceForDevice_1($deviceId)->fireEvent_1($gameKeyEvent);
                $this->touchButtonRecognizer->currentlyPressedTouchButtonSingleton->removeAt_1($index);
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MultitouchReleaseHelper(): void {
    \org\allbinary\input\motion\button\MultitouchReleaseHelper::jclinit();
}

