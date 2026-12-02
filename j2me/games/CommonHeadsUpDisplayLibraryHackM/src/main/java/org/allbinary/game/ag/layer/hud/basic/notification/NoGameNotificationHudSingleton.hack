// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\notification;

class NoGameNotificationHudSingleton extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $gameNotificationHud = null;
    public static bool $jci_NoGameNotificationHudSingleton = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoGameNotificationHudSingleton) {
            return;
        }
        self::$jci_NoGameNotificationHudSingleton = true;
        self::$instance = (new \org\allbinary\game\ag\layer\hud\basic\notification\NoGameNotificationHudSingleton())->jinit_NoGameNotificationHudSingleton_0();
    }

    public function initFields_NoGameNotificationHudSingleton(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->gameNotificationHud = \org\allbinary\game\ag\layer\hud\basic\notification\GameNotificationHud::$NULL_GAME_NOTIFICATION;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_NoGameNotificationHudSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoGameNotificationHudSingleton();
        try {
            $basicHudFactory = \org\allbinary\game\graphics\hud\BasicHudFactory::getInstance_0();
            $this->gameNotificationHud = (new \org\allbinary\game\ag\layer\hud\basic\notification\NoGameGameNotificationHud())->jinit_NoGameGameNotificationHud_0();
        } catch (\Throwable $jxN69103) {
            $jcN69103 = \JR::caught($jxN69103);
            if (($jcN69103 is \java\lang\Exception)) {
                $e = $jcN69103;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN69103;
            }
        }
        return $this;
    }
    public function getGameNotificationHud_0(): dynamic {
        return $this->gameNotificationHud;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoGameNotificationHudSingleton(): void {
    \org\allbinary\game\ag\layer\hud\basic\notification\NoGameNotificationHudSingleton::jclinit();
}

