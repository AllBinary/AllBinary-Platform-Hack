// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class Sound extends \java\lang\Object_ implements \org\allbinary\media\audio\SoundInterface, \java\lang\Runnable {
    public dynamic $resource = null;
    public dynamic $player = null;
    public static bool $jci_Sound = false;

    public static function jclinit(): void {
        if (self::$jci_Sound) {
            return;
        }
        self::$jci_Sound = true;
    }

    public function initFields_Sound(): this {
        $this->player = \org\allbinary\media\audio\NoPlayer::$NO_PLAYER;
        return $this;
    }
    public function jinit_Sound_1(dynamic $resource): this {
        $this->jinit_Object_0();
        $this->initFields_Sound();
        $this->resource = $resource;
        return $this;
    }
    public function getResource_0(): dynamic {
        return $this->resource;
    }
    public function getPlayerP_0(): dynamic {
        return $this->player;
    }
    public function setPlayerP_1(dynamic $player): void {
        $this->player = $player;
    }
    public function init_0(): void {
    }
    public function getDuration_0(): int {
        return -1;
    }
    public function run_0(): void {
        try {
            $this->player->start_0();
        } catch (\Throwable $jxN70513) {
            $jcN70513 = \JR::caught($jxN70513);
            if (($jcN70513 is \java\lang\Exception)) {
                $e = $jcN70513;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::put_3($commonStrings->EXCEPTION, $this, $commonStrings->RUN);
            } else {
                throw $jxN70513;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_Sound(): void {
    \org\allbinary\media\audio\Sound::jclinit();
}

