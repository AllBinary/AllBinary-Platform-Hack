// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class GameKeyUtil extends \java\lang\Object_ {
    public static bool $jci_GameKeyUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameKeyUtil) {
            return;
        }
        self::$jci_GameKeyUtil = true;
        self::$instance = (new \org\allbinary\game\input\GameKeyUtil())->jinit_GameKeyUtil_0();
    }

    public function initFields_GameKeyUtil(): this {
        return $this;
    }

    public function jinit_GameKeyUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameKeyUtil();
        return $this;
    }
    public function isDirectionKey_1(int $key): bool {
        if ((((($key == \javax\microedition\lcdui\Canvas::$UP) || ($key == \javax\microedition\lcdui\Canvas::$DOWN)) || ($key == \javax\microedition\lcdui\Canvas::$LEFT)) || ($key == \javax\microedition\lcdui\Canvas::$RIGHT))) {
            return true;
        } else {
            return false;
        }
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameKeyUtil(): void {
    \org\allbinary\game\input\GameKeyUtil::jclinit();
}

