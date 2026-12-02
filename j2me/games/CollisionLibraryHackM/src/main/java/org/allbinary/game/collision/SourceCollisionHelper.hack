// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class SourceCollisionHelper extends \org\allbinary\game\collision\CollisionHelper {
    public static bool $jci_SourceCollisionHelper = false;

    public static function jclinit(): void {
        if (self::$jci_SourceCollisionHelper) {
            return;
        }
        self::$jci_SourceCollisionHelper = true;
    }

    public function initFields_SourceCollisionHelper(): this {
        return $this;
    }
    public function jinit_SourceCollisionHelper_1(dynamic $layerInterface): this {
        $this->jinit_CollisionHelper_1($layerInterface);
        $this->initFields_SourceCollisionHelper();
        return $this;
    }
    public function isCollidable_1(dynamic $layerInterface): bool {
        if ((!\JR::same($this->sourceLayerInterface, $layerInterface))) {
            return true;
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_SourceCollisionHelper(): void {
    \org\allbinary\game\collision\SourceCollisionHelper::jclinit();
}

