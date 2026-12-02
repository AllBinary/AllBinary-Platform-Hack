// Generated Code Do Not Modify
namespace org\allbinary\game;

class Intermission extends \java\lang\Object_ implements \org\allbinary\game\IntermissionInterface {
    public bool $enabled = false;
    public dynamic $timeElapsedHelper = null;
    public dynamic $intermissionEnableListener = null;
    public static bool $jci_Intermission = false;

    public static function jclinit(): void {
        if (self::$jci_Intermission) {
            return;
        }
        self::$jci_Intermission = true;
    }

    public function initFields_Intermission(): this {
        $this->timeElapsedHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(0);
        $this->intermissionEnableListener = \org\allbinary\game\NullIntermissionEnableListener::getInstance_0();
        return $this;
    }
    public function jinit_Intermission_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Intermission();
        return $this;
    }
    public function setListener_1(dynamic $enableListener): void {
        $this->intermissionEnableListener = $enableListener;
    }
    public function getTimeDelayHelper_0(): dynamic {
        return $this->timeElapsedHelper;
    }
    public function setEnabled_1(bool $enabled): void {
        $this->enabled = $enabled;
        if ($this->isEnabled_0()) {
            $this->getTimeDelayHelper_0()->setStartTimeTNT_0();
        }
        $this->intermissionEnableListener->notifyIntermission_1($enabled);
    }
    public function isEnabled_0(): bool {
        return $this->enabled;
    }
}

<<__DynamicallyCallable>>
function jclinit_Intermission(): void {
    \org\allbinary\game\Intermission::jclinit();
}

