// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class DemoGameBehavior extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_DemoGameBehavior = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DemoGameBehavior) {
            return;
        }
        self::$jci_DemoGameBehavior = true;
        self::$instance = (new \org\allbinary\game\displayable\canvas\DemoGameBehavior())->jinit_DemoGameBehavior_0();
    }

    public function initFields_DemoGameBehavior(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_DemoGameBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DemoGameBehavior();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
    }
    public function pause_1(dynamic $allBinaryGameCanvas): void {
    }
    public function unPause_1(dynamic $allBinaryGameCanvas): void {
    }
    public function updateTouch_1(dynamic $allBinaryGameCanvas): void {
    }
    public function updateScreenButtonPaintable_1(dynamic $allBinaryGameCanvas): void {
        $allBinaryGameCanvas->setTouchPaintableP_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
    }
    public function setGameState_1(dynamic $allBinaryGameCanvas): void {
    }
    public function removeAllGameKeyInputListeners_1(dynamic $allBinaryGameCanvas): void {
    }
    public function updateEndGameProcessor_1(dynamic $allBinaryGameCanvas): void {
    }
    public function buildGame_1(dynamic $allBinaryGameCanvas): void {
    }
    public function run_1(dynamic $allBinaryGameCanvas): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->logUtil->putF_3(\JV::toString_0(\org\allbinary\game\GameTypeFactory::getInstance_0()->BOT), $this, $commonStrings->RUN);
    }
    public function setHighScore_6(dynamic $abeClientInformation, dynamic $allBinaryGameCanvas, dynamic $name, int $score, bool $autoSubmit, bool $isLast): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoGameBehavior(): void {
    \org\allbinary\game\displayable\canvas\DemoGameBehavior::jclinit();
}

