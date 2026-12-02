// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement;

class AdConfiguration extends \java\lang\Object_ {
    public dynamic $INNERACTIVE = null;
    public dynamic $LEADBOLT = null;
    public dynamic $ADMOB = null;
    public static bool $jci_AdConfiguration = false;

    public static function jclinit(): void {
        if (self::$jci_AdConfiguration) {
            return;
        }
        self::$jci_AdConfiguration = true;
    }

    public function initFields_AdConfiguration(): this {
        return $this;
    }
    public function jinit_AdConfiguration_1(dynamic $advertIdArray): this {
        $this->jinit_Object_0();
        $this->initFields_AdConfiguration();
        $this->INNERACTIVE = $advertIdArray->a[0];
        $this->ADMOB = $advertIdArray->a[1];
        $this->LEADBOLT = $advertIdArray->a[2];
        return $this;
    }
    public function getValidAdSpots_0(): dynamic {
        return \JR::newArray(0, null);
    }
    public function process_1(dynamic $gameState): void {
    }
    public function processDemo_1(int $state): void {
    }
    public function setShowAds_0(): void {
    }
    public function setToggleAds_1(bool $showAds): void {
    }
    public function isShowAds_0(): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdConfiguration(): void {
    \org\allbinary\business\advertisement\AdConfiguration::jclinit();
}

