// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class ReleaseHelper extends \java\lang\Object_ {
    public dynamic $touchButtonRecognizer = null;
    public static bool $jci_ReleaseHelper = false;

    public static function jclinit(): void {
        if (self::$jci_ReleaseHelper) {
            return;
        }
        self::$jci_ReleaseHelper = true;
    }

    public function initFields_ReleaseHelper(): this {
        return $this;
    }
    public function jinit_ReleaseHelper_1(dynamic $touchButtonRecognizer): this {
        $this->jinit_Object_0();
        $this->initFields_ReleaseHelper();
        $this->touchButtonRecognizer = $touchButtonRecognizer;
        return $this;
    }
    public function release_2(dynamic $touchButtonInput, int $deviceId): void {
        $nextTouchButtonInput = \JR::nul();
        $gameKeyEvent = \JR::nul();
        $index = \JR::i32($this->touchButtonRecognizer->currentlyPressedTouchButtonSingleton->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $nextTouchButtonInput = $this->touchButtonRecognizer->currentlyPressedTouchButtonSingleton->get_1($index);
            $gameKeyEvent = $nextTouchButtonInput->getGameKeyEvent_0();
            $this->touchButtonRecognizer->upGameKeyEventHandler->fireEvent_1($gameKeyEvent);
            $this->touchButtonRecognizer->upGameKeyEventHandler->getInstanceForDevice_1($deviceId)->fireEvent_1($gameKeyEvent);
            $this->touchButtonRecognizer->currentlyPressedTouchButtonSingleton->removeAt_1($index);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ReleaseHelper(): void {
    \org\allbinary\input\motion\button\ReleaseHelper::jclinit();
}

