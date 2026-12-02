// Generated Code Do Not Modify
namespace org\allbinary\game\combat\destroy;

class DestroyableSimpleBehavior extends \org\allbinary\game\combat\destroy\DestroyableBaseBehavior {
    public dynamic $ownerLayer = null;
    public bool $destroyed = false;
    public static bool $jci_DestroyableSimpleBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_DestroyableSimpleBehavior) {
            return;
        }
        self::$jci_DestroyableSimpleBehavior = true;
    }

    public function initFields_DestroyableSimpleBehavior(): this {
        $this->destroyed = false;
        return $this;
    }
    public function jinit_DestroyableSimpleBehavior_1(dynamic $ownerLayer): this {
        $this->jinit_DestroyableBaseBehavior_0();
        $this->initFields_DestroyableSimpleBehavior();
        $this->ownerLayer = $ownerLayer;
        return $this;
    }
    public function isDestroyed_0(): bool {
        return $this->destroyed;
    }
    public function setDestroyed_1(bool $destroyed): void {
        $this->destroyed = $destroyed;
        if ($this->isDestroyed_0()) {
            \org\allbinary\game\combat\destroy\DestroyedLayerProcessor::getInstance_0()->add_1($this->ownerLayer);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DestroyableSimpleBehavior(): void {
    \org\allbinary\game\combat\destroy\DestroyableSimpleBehavior::jclinit();
}

