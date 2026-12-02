// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class NullAudioFormat extends \java\lang\Object_ {
    public static bool $jci_NullAudioFormat = false;
    public static dynamic $NULL_AUDIO_FORMAT = null;

    public static function jclinit(): void {
        if (self::$jci_NullAudioFormat) {
            return;
        }
        self::$jci_NullAudioFormat = true;
        self::$NULL_AUDIO_FORMAT = (new \javax\sound\sampled\AudioFormat())->jinit_AudioFormat_7(\javax\sound\sampled\AudioFormat::$Encoding->PCM_UNSIGNED, \JR::f32(0.0), 0, 0, 0, \JR::f32(0.0), false);
    }

    public function initFields_NullAudioFormat(): this {
        return $this;
    }

    public function jinit_NullAudioFormat_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullAudioFormat();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullAudioFormat(): void {
    \org\allbinary\media\audio\NullAudioFormat::jclinit();
}

