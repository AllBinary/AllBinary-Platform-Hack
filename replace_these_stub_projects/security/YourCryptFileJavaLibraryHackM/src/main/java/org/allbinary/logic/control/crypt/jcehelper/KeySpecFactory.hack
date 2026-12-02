// Generated Code Do Not Modify
namespace org\allbinary\logic\control\crypt\jcehelper;

class KeySpecFactory extends \java\lang\Object_ {
    public static bool $jci_KeySpecFactory = false;
    public static dynamic $DES = 'DES';
    public static dynamic $DESEDE = 'DESede';

    public static function jclinit(): void {
        if (self::$jci_KeySpecFactory) {
            return;
        }
        self::$jci_KeySpecFactory = true;
    }

    public function initFields_KeySpecFactory(): this {
        return $this;
    }
    public function jinit_KeySpecFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_KeySpecFactory();
        return $this;
    }
    public static function getInstance_2(dynamic $algorithm, dynamic $keyData): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_KeySpecFactory(): void {
    \org\allbinary\logic\control\crypt\jcehelper\KeySpecFactory::jclinit();
}

