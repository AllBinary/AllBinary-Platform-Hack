// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class SoundStrings extends \java\lang\Object_ {
    public dynamic $STOP_ALL = null;
    public dynamic $CLOSE_ALL = null;
    public dynamic $SOUND = null;
    public dynamic $INIT_SOUND = null;
    public dynamic $STOPPING_SOUND = null;
    public dynamic $CLOSING_SOUND = null;
    public static bool $jci_SoundStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SoundStrings) {
            return;
        }
        self::$jci_SoundStrings = true;
        self::$instance = (new \org\allbinary\media\audio\SoundStrings())->jinit_SoundStrings_0();
    }

    public function initFields_SoundStrings(): this {
        $this->STOP_ALL = 'stopAll';
        $this->CLOSE_ALL = 'closeAll';
        $this->SOUND = ' Sound: ';
        $this->INIT_SOUND = 'Initializing Sound: ';
        $this->STOPPING_SOUND = 'Stopping Sound: ';
        $this->CLOSING_SOUND = 'Closing Sound: ';
        return $this;
    }

    public function jinit_SoundStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SoundStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_SoundStrings(): void {
    \org\allbinary\media\audio\SoundStrings::jclinit();
}

