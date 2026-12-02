// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement;

class GameAdStateBase extends \java\lang\Object_ {
    public dynamic $adConfigurationP = null;
    public dynamic $advertisementsP = null;
    public bool $okayToShowAdsP = false;
    public static bool $jci_GameAdStateBase = false;

    public static function jclinit(): void {
        if (self::$jci_GameAdStateBase) {
            return;
        }
        self::$jci_GameAdStateBase = true;
    }

    public function initFields_GameAdStateBase(): this {
        $this->advertisementsP = (new \org\allbinary\business\advertisement\Advertisements())->jinit_Advertisements_0();
        return $this;
    }
    public function jinit_GameAdStateBase_1(dynamic $adConfiguration): this {
        $this->jinit_Object_0();
        $this->initFields_GameAdStateBase();
        $this->adConfigurationP = $adConfiguration;
        return $this;
    }
    public function initViewArray_1(dynamic $viewArray): void {
    }
    public function onStart_1(dynamic $anyType): void {
        $this->init_0();
    }
    public function init_0(): void {
    }
    public function isShowingAtLocation_1(int $location): bool {
        return false;
    }
    public function isShowingAt_0(): bool {
        return false;
    }
    public function show_0(): void {
    }
    public function hide_0(): void {
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function processAdState_2(dynamic $gameState, dynamic $gameType): void {
    }
    public function processPageAdState_0(): void {
    }
    public function playingAdState_0(): void {
    }
    public function playingAdStateWH_2(int $width, int $height): void {
    }
    public function notPlayingAdState_0(): void {
    }
    public function setGameIsReady_1(bool $gameIsReady): void {
    }
    public function isGameIsReady_0(): bool {
        return false;
    }
    public function getAdvertisements_0(): dynamic {
        return $this->advertisementsP;
    }
    public function getAdConfiguration_0(): dynamic {
        return $this->adConfigurationP;
    }
    public function isOkayToShowPageAd_0(): bool {
        return false;
    }
    public function setOkayToShowAds_1(bool $okayToShowAds): void {
        $this->okayToShowAdsP = $okayToShowAds;
    }
    public function isOkayToShowAds_0(): bool {
        return $this->okayToShowAdsP;
    }
    public function isEnabled_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameAdStateBase(): void {
    \org\allbinary\business\advertisement\GameAdStateBase::jclinit();
}

