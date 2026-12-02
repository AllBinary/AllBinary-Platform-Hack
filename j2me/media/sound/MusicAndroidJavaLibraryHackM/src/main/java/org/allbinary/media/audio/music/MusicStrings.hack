// Generated Code Do Not Modify
namespace org\allbinary\media\audio\music;

class MusicStrings extends \java\lang\Object_ {
    public dynamic $SONG_EXTRA = null;
    public dynamic $LEFT_VOLUME = null;
    public dynamic $RIGHT_VOLUME = null;
    public static bool $jci_MusicStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MusicStrings) {
            return;
        }
        self::$jci_MusicStrings = true;
        self::$instance = (new \org\allbinary\media\audio\music\MusicStrings())->jinit_MusicStrings_0();
    }

    public function initFields_MusicStrings(): this {
        $this->SONG_EXTRA = 'SONG';
        $this->LEFT_VOLUME = 'LEFT_VOLUME';
        $this->RIGHT_VOLUME = 'RIGHT_VOLUME';
        return $this;
    }

    public function jinit_MusicStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MusicStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_MusicStrings(): void {
    \org\allbinary\media\audio\music\MusicStrings::jclinit();
}

