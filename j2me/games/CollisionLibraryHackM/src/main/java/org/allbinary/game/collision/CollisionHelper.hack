// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollisionHelper extends \java\lang\Object_ {
    public dynamic $sourceLayerInterface = null;
    public static bool $jci_CollisionHelper = false;

    public static function jclinit(): void {
        if (self::$jci_CollisionHelper) {
            return;
        }
        self::$jci_CollisionHelper = true;
    }

    public function initFields_CollisionHelper(): this {
        return $this;
    }
    public function jinit_CollisionHelper_1(dynamic $sourceLayerInterface): this {
        $this->jinit_Object_0();
        $this->initFields_CollisionHelper();
        $this->sourceLayerInterface = $sourceLayerInterface;
        return $this;
    }
    public function isCollidable_1(dynamic $layerInterface): bool {
        return true;
    }
    public function getOwnerLayerInterface_0(): dynamic {
        return $this->sourceLayerInterface;
    }
    public function setOwnerLayerInterface_1(dynamic $sourceLayerInterface): void {
        $this->sourceLayerInterface = $sourceLayerInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollisionHelper(): void {
    \org\allbinary\game\collision\CollisionHelper::jclinit();
}

