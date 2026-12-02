// Generated Code Do Not Modify
namespace org\allbinary\animation;

class TimedVectorAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\VectorAnimationFactoryInterface {
    public static bool $jci_TimedVectorAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TimedVectorAnimationFactory) {
            return;
        }
        self::$jci_TimedVectorAnimationFactory = true;
    }

    public function initFields_TimedVectorAnimationFactory(): this {
        return $this;
    }

    public function jinit_TimedVectorAnimationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TimedVectorAnimationFactory();
        return $this;
    }
    public function getInstance_2(dynamic $points, dynamic $basicColor): dynamic {
        return (new \org\allbinary\animation\TimedVectorAnimation())->jinit_TimedVectorAnimation_3($points, $basicColor, \org\allbinary\animation\AnimationBehavior::getInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TimedVectorAnimationFactory(): void {
    \org\allbinary\animation\TimedVectorAnimationFactory::jclinit();
}

