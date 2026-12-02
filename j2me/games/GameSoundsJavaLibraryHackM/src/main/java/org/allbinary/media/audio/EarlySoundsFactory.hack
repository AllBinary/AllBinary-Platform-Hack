// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class EarlySoundsFactory extends \org\allbinary\media\audio\BaseSoundsFactory {
    public static bool $jci_EarlySoundsFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_EarlySoundsFactory) {
            return;
        }
        self::$jci_EarlySoundsFactory = true;
        self::$instance = (new \org\allbinary\media\audio\EarlySoundsFactory())->jinit_EarlySoundsFactory_0();
    }

    public function initFields_EarlySoundsFactory(): this {
        return $this;
    }

    public function jinit_EarlySoundsFactory_0(): this {
        $this->jinit_BaseSoundsFactory_0();
        $this->initFields_EarlySoundsFactory();
        return $this;
    }
    public function getSoundInterfaceArray_0(): dynamic {
        $soundInterfaceArray = \JR::newArray(2, null);
        $index = 0;
        $soundInterfaceArray->a[\JR::postIncI(inout $index, +1, 'INT')] = \org\allbinary\media\audio\SelectSound::getInstance_0();
        $soundInterfaceArray->a[\JR::postIncI(inout $index, +1, 'INT')] = \org\allbinary\media\audio\ErrorSound::getInstance_0();
        return $soundInterfaceArray;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_EarlySoundsFactory(): void {
    \org\allbinary\media\audio\EarlySoundsFactory::jclinit();
}

