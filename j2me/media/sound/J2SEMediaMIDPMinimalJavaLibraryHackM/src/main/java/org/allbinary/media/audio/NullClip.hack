// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class NullClip extends \java\lang\Object_ implements \javax\sound\sampled\Clip {
    public static bool $jci_NullClip = false;
    public static dynamic $NULL_CONTROL = null;

    public static function jclinit(): void {
        if (self::$jci_NullClip) {
            return;
        }
        self::$jci_NullClip = true;
        self::$NULL_CONTROL = (new \org\allbinary\media\audio\NullJ2SEControl())->jinit_NullJ2SEControl_1(\javax\sound\sampled\BooleanControl::$Type->MUTE);
    }

    public function initFields_NullClip(): this {
        return $this;
    }

    public function jinit_NullClip_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullClip();
        return $this;
    }
    public function open_4(dynamic $format, dynamic $data, int $offset, int $bufferSize): void {
    }
    public function open_1(dynamic $stream): void {
    }
    public function getFrameLength_0(): int {
        return 0;
    }
    public function getMicrosecondLength_0(): int {
        return 0;
    }
    public function setFramePosition_1(int $frames): void {
    }
    public function setMicrosecondPosition_1(int $microseconds): void {
    }
    public function setLoopPoints_2(int $start, int $end): void {
    }
    public function loop_1(int $count): void {
    }
    public function drain_0(): void {
    }
    public function flush_0(): void {
    }
    public function start_0(): void {
    }
    public function stop_0(): void {
    }
    public function isRunning_0(): bool {
        return false;
    }
    public function isActive_0(): bool {
        return false;
    }
    public function getFormat_0(): dynamic {
        return \org\allbinary\media\audio\NullAudioFormat::$NULL_AUDIO_FORMAT;
    }
    public function getBufferSize_0(): int {
        return 0;
    }
    public function available_0(): int {
        return 0;
    }
    public function getFramePosition_0(): int {
        return 0;
    }
    public function getLongFramePosition_0(): int {
        return 0;
    }
    public function getMicrosecondPosition_0(): int {
        return 0;
    }
    public function getLevel_0(): num {
        return \JR::f32(0.0);
    }
    public function getLineInfo_0(): dynamic {
        return (new \javax\sound\sampled\DataLine_Info())->jinit_Info_2(\JR::getClass($this), \org\allbinary\media\audio\NullAudioFormat::$NULL_AUDIO_FORMAT);
    }
    public function open_0(): void {
    }
    public function close_0(): void {
    }
    public function isOpen_0(): bool {
        return false;
    }
    public function getControls_0(): dynamic {
        return \JR::newArray(0, null);
    }
    public function isControlSupported_1(dynamic $control): bool {
        return false;
    }
    public function getControl_1(dynamic $control): dynamic {
        return self::$NULL_CONTROL;
    }
    public function addLineListener_1(dynamic $listener): void {
    }
    public function removeLineListener_1(dynamic $listener): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullClip(): void {
    \org\allbinary\media\audio\NullClip::jclinit();
}

