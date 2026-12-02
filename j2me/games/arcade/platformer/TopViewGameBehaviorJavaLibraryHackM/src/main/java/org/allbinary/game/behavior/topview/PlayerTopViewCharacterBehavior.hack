// Generated Code Do Not Modify
namespace org\allbinary\game\behavior\topview;

class PlayerTopViewCharacterBehavior extends \org\allbinary\game\behavior\topview\TopViewCharacterBehavior {
    public dynamic $logUtil = null;
    public static bool $jci_PlayerTopViewCharacterBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_PlayerTopViewCharacterBehavior) {
            return;
        }
        self::$jci_PlayerTopViewCharacterBehavior = true;
    }

    public function initFields_PlayerTopViewCharacterBehavior(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_PlayerTopViewCharacterBehavior_0(): this {
        $this->jinit_TopViewCharacterBehavior_0();
        $this->initFields_PlayerTopViewCharacterBehavior();
        return $this;
    }
    public function terrainEvent_6(dynamic $layer, dynamic $direction, int $x, int $y, dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellPosition): void {
        \org\allbinary\game\tracking\TrackingEventHandler::getInstance_0()->fireEvent_1(\org\allbinary\game\tracking\TrackingEventCircularStaticPool::getInstance_0()->getNextInstance_1($layer));
    }
    public function terrainMove_4(dynamic $layer, dynamic $geographicMapInterfaceArray, int $x, int $y): void {
        $basicGeographicMapUtil = \org\allbinary\media\graphics\geography\map\BasicGeographicMapUtil::getInstance_0();
        $basicGeographicMapUtil->setPosition_3($geographicMapInterfaceArray, $x, $y);
    }
    public function moveIfOnScreen_3(dynamic $layer, int $ax, int $ay): void {
    }
    public function isTiledLayerMoveable_3(dynamic $terrainTiledLayer, int $x, int $y): bool {
        return ((((\JR::i32($terrainTiledLayer->getXP_0() + \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->getLastWidth_0()) < $terrainTiledLayer->getWidth_0()) || ($x < 0))) && ((($terrainTiledLayer->getXP_0() > 0) || ($x > 0))));
    }
}

<<__DynamicallyCallable>>
function jclinit_PlayerTopViewCharacterBehavior(): void {
    \org\allbinary\game\behavior\topview\PlayerTopViewCharacterBehavior::jclinit();
}

