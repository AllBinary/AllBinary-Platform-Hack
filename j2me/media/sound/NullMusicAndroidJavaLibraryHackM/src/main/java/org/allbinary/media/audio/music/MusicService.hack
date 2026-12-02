// Generated Code Do Not Modify
namespace org\allbinary\media\audio\music;

class MusicService extends \org\allbinary\media\audio\music\BaseMusicService {
    public static bool $jci_MusicService = false;

    public static function jclinit(): void {
        if (self::$jci_MusicService) {
            return;
        }
        self::$jci_MusicService = true;
    }

    public function initFields_MusicService(): this {
        return $this;
    }

    public function jinit_MusicService_0(): this {
        $this->jinit_BaseMusicService_0();
        $this->initFields_MusicService();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MusicService(): void {
    \org\allbinary\media\audio\music\MusicService::jclinit();
}

