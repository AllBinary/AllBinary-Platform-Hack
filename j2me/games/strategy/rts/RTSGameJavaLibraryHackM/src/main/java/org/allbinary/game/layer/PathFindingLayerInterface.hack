// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

interface PathFindingLayerInterface extends \org\allbinary\game\layer\waypoint\WaypointLayerInterface, \org\allbinary\game\input\GameKeyEventSourceInterface, \org\allbinary\game\identification\GroupInterfaceCompositeInterface, \org\allbinary\game\combat\destroy\DestroyableInterface {
}

class PathFindingLayerInterface_jstatics {
    public static bool $jci_PathFindingLayerInterface = false;

    public static function jclinit(): void {
        if (self::$jci_PathFindingLayerInterface) {
            return;
        }
        self::$jci_PathFindingLayerInterface = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFindingLayerInterface(): void {
    \org\allbinary\game\layer\PathFindingLayerInterface_jstatics::jclinit();
}

