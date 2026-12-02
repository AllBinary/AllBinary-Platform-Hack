// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class LineAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public dynamic $basicColor = null;
    public static bool $jci_LineAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_LineAnimationFactory) {
            return;
        }
        self::$jci_LineAnimationFactory = true;
    }

    public function initFields_LineAnimationFactory(): this {
        return $this;
    }
    public function jinit_LineAnimationFactory_1(dynamic $basicColor): this {
        $this->jinit_Object_0();
        $this->initFields_LineAnimationFactory();
        $this->basicColor = $basicColor;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        return (new \org\allbinary\animation\vector\LineAnimation())->jinit_LineAnimation_1($this->basicColor);
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_LineAnimationFactory(): void {
    \org\allbinary\animation\vector\LineAnimationFactory::jclinit();
}

