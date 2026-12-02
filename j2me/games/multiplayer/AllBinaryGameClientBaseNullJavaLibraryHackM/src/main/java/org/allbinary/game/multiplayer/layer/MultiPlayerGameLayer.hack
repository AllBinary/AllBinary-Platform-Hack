// Generated Code Do Not Modify
namespace org\allbinary\game\multiplayer\layer;

class MultiPlayerGameLayer extends \org\allbinary\game\layer\special\CollidableDestroyableDamageableLayer implements \org\allbinary\game\multiplayer\layer\MultiPlayerGameLayerInterface {
    public static bool $jci_MultiPlayerGameLayer = false;

    public static function jclinit(): void {
        if (self::$jci_MultiPlayerGameLayer) {
            return;
        }
        self::$jci_MultiPlayerGameLayer = true;
    }

    public function initFields_MultiPlayerGameLayer(): this {
        return $this;
    }
    public function jinit_MultiPlayerGameLayer_5(dynamic $remoteInfo, dynamic $groupInterface, dynamic $name, dynamic $layerInfo, dynamic $viewPosition): this {
        $this->jinit_CollidableDestroyableDamageableLayer_4($groupInterface, $name, $layerInfo, $viewPosition);
        $this->initFields_MultiPlayerGameLayer();
        return $this;
    }
    public function getMultiplayerBehavior_0(): dynamic {
        return \org\allbinary\game\multiplayer\layer\MultiplayerBehavior::$NULL_MULTIPLAYER_BEHAVIOR;
    }
    public function setPingInfo_1(bool $show): void {
    }
    public function setFiring_1(int $firing): void {
    }
    public function getFiring_0(): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_MultiPlayerGameLayer(): void {
    \org\allbinary\game\multiplayer\layer\MultiPlayerGameLayer::jclinit();
}

