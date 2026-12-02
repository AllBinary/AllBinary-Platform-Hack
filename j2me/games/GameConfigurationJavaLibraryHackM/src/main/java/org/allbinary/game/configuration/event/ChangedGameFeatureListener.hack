// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\event;

class ChangedGameFeatureListener extends \org\allbinary\game\configuration\event\BaseChangedGameFeatureListener {
    public static bool $jci_ChangedGameFeatureListener = false;
    public static dynamic $gameFeatureListener = null;

    public static function jclinit(): void {
        if (self::$jci_ChangedGameFeatureListener) {
            return;
        }
        self::$jci_ChangedGameFeatureListener = true;
        self::$gameFeatureListener = (new \org\allbinary\game\configuration\event\ChangedGameFeatureListener())->jinit_ChangedGameFeatureListener_0();
    }

    public function initFields_ChangedGameFeatureListener(): this {
        return $this;
    }

    public function jinit_ChangedGameFeatureListener_0(): this {
        $this->jinit_BaseChangedGameFeatureListener_0();
        $this->initFields_ChangedGameFeatureListener();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$gameFeatureListener;
    }
    public function isChangedGameConfiguration_1(dynamic $gameConfiguration): bool {
        return \JV::contains_1($this->list, $gameConfiguration);
    }
}

<<__DynamicallyCallable>>
function jclinit_ChangedGameFeatureListener(): void {
    \org\allbinary\game\configuration\event\ChangedGameFeatureListener::jclinit();
}

