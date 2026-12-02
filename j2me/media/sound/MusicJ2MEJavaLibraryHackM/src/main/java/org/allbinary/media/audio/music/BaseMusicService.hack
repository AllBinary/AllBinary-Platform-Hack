// Generated Code Do Not Modify
namespace org\allbinary\media\audio\music;

class BaseMusicService extends \java\lang\Object_ {
    public static bool $jci_BaseMusicService = false;

    public static function jclinit(): void {
        if (self::$jci_BaseMusicService) {
            return;
        }
        self::$jci_BaseMusicService = true;
    }

    public function initFields_BaseMusicService(): this {
        return $this;
    }

    public function jinit_BaseMusicService_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseMusicService();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseMusicService(): void {
    \org\allbinary\media\audio\music\BaseMusicService::jclinit();
}

