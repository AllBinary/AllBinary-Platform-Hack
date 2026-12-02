// Generated Code Do Not Modify
namespace org\allbinary\input;

class NoAllBinarySensor extends \org\allbinary\input\AllBinarySensor {
    public static bool $jci_NoAllBinarySensor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoAllBinarySensor) {
            return;
        }
        self::$jci_NoAllBinarySensor = true;
        self::$instance = (new \org\allbinary\input\NoAllBinarySensor())->jinit_NoAllBinarySensor_0();
    }

    public function initFields_NoAllBinarySensor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_NoAllBinarySensor_0(): this {
        $this->jinit_AllBinarySensor_0();
        $this->initFields_NoAllBinarySensor();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoAllBinarySensor(): void {
    \org\allbinary\input\NoAllBinarySensor::jclinit();
}

