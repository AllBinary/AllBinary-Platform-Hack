// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class BaseSoundsFactory extends \java\lang\Object_ implements \org\allbinary\media\audio\SoundsFactoryInterface {
    public bool $initialized = false;
    public static bool $jci_BaseSoundsFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BaseSoundsFactory) {
            return;
        }
        self::$jci_BaseSoundsFactory = true;
    }

    public function initFields_BaseSoundsFactory(): this {
        return $this;
    }

    public function jinit_BaseSoundsFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseSoundsFactory();
        return $this;
    }
    public function init_0(): void {
    }
    public function getSoundInterfaceArray_0(): dynamic {
        return \JR::newArray(0, null);
    }
    public function setInitialized_1(bool $initialized): void {
        $this->initialized = $initialized;
    }
    public function isInitialized_0(): bool {
        return $this->initialized;
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseSoundsFactory(): void {
    \org\allbinary\media\audio\BaseSoundsFactory::jclinit();
}

