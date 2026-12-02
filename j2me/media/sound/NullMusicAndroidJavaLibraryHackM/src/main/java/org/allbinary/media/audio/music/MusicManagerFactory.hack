// Generated Code Do Not Modify
namespace org\allbinary\media\audio\music;

class MusicManagerFactory extends \java\lang\Object_ {
    public static bool $jci_MusicManagerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_MusicManagerFactory) {
            return;
        }
        self::$jci_MusicManagerFactory = true;
    }

    public function initFields_MusicManagerFactory(): this {
        return $this;
    }

    public function jinit_MusicManagerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MusicManagerFactory();
        return $this;
    }
    public static function createMusicManager_1(dynamic $soundList): dynamic {
        return (new \org\allbinary\media\audio\music\MusicManager())->jinit_MusicManager_2(\JR::classOf('\org\allbinary\media\audio\music\MusicService'), $soundList);
    }
}

<<__DynamicallyCallable>>
function jclinit_MusicManagerFactory(): void {
    \org\allbinary\media\audio\music\MusicManagerFactory::jclinit();
}

