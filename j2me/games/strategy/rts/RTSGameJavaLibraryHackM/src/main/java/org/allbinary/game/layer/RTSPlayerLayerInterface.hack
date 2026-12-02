// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

interface RTSPlayerLayerInterface extends \org\allbinary\game\ag\layer\hud\basic\notification\GameNotificationHudCompositeInterface, \org\allbinary\game\input\BuildMenuCompositeInterface, \org\allbinary\game\input\PlayerGameInputCompositeInterface, \org\allbinary\game\combat\destroy\event\DestroyedEventListenerInterface, \org\allbinary\game\tick\TickableInterface, \org\allbinary\game\layer\PathFindingLayerInterface {
}

class RTSPlayerLayerInterface_jstatics {
    public static bool $jci_RTSPlayerLayerInterface = false;

    public static function jclinit(): void {
        if (self::$jci_RTSPlayerLayerInterface) {
            return;
        }
        self::$jci_RTSPlayerLayerInterface = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSPlayerLayerInterface(): void {
    \org\allbinary\game\layer\RTSPlayerLayerInterface_jstatics::jclinit();
}

