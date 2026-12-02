// Generated Code Do Not Modify
namespace javax\microedition\lcdui;

class NullCanvas extends \javax\microedition\lcdui\Canvas {
    public static bool $jci_NullCanvas = false;
    public static dynamic $NULL_CANVAS = null;

    public static function jclinit(): void {
        if (self::$jci_NullCanvas) {
            return;
        }
        self::$jci_NullCanvas = true;
        self::$NULL_CANVAS = (new \javax\microedition\lcdui\NullCanvas())->jinit_NullCanvas_0();
    }

    public function initFields_NullCanvas(): this {
        return $this;
    }
    public function jinit_NullCanvas_0(): this {
        $this->jinit_Canvas_0();
        $this->initFields_NullCanvas();
        return $this;
    }
    public function setFullScreenMode_1(bool $mode): void {
    }
    public function sizeChanged_2(int $w, int $h): void {
    }
    public function getCommandStack_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isCommand_1(dynamic $command): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function addCommand_1(dynamic $command): void {
    }
    public function removeCommand_1(dynamic $command): void {
    }
    public function removeAllCommands_0(): void {
    }
    public function setCommandListener_1(dynamic $l): void {
    }
    public function getCustomCommandListener_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isPaused_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function removePauseCommand_0(): void {
    }
    public function pause_0(): void {
    }
    public function unPause_0(): void {
    }
    public function process_0(): void {
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function destroy_0(): void {
    }
    public function setPaused_1(bool $isPaused): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function pointerDragged_2(int $x, int $y): void {
    }
    public function pointerPressed_2(int $x, int $y): void {
    }
    public function pointerReleased_2(int $x, int $y): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullCanvas(): void {
    \javax\microedition\lcdui\NullCanvas::jclinit();
}

