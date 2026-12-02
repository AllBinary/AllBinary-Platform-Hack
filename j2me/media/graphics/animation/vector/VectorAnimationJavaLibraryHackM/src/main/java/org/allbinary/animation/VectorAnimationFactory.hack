// Generated Code Do Not Modify
namespace org\allbinary\animation;

class VectorAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\VectorAnimationFactoryInterface {
    public static bool $jci_VectorAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_VectorAnimationFactory) {
            return;
        }
        self::$jci_VectorAnimationFactory = true;
    }

    public function initFields_VectorAnimationFactory(): this {
        return $this;
    }

    public function jinit_VectorAnimationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_VectorAnimationFactory();
        return $this;
    }
    public function getInstance_2(dynamic $points, dynamic $basicColor): dynamic {
        return (new \org\allbinary\animation\VectorAnimation())->jinit_VectorAnimation_3($points, $basicColor, \org\allbinary\animation\AnimationBehavior::getInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorAnimationFactory(): void {
    \org\allbinary\animation\VectorAnimationFactory::jclinit();
}

