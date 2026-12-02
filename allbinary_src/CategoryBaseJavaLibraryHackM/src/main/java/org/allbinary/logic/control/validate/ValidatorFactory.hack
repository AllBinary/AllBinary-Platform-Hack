// Generated Code Do Not Modify
namespace org\allbinary\logic\control\validate;

class ValidatorFactory extends \java\lang\Object_ {
    public static bool $jci_ValidatorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ValidatorFactory) {
            return;
        }
        self::$jci_ValidatorFactory = true;
    }

    public function initFields_ValidatorFactory(): this {
        return $this;
    }
    public function jinit_ValidatorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ValidatorFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidatorFactory(): void {
    \org\allbinary\logic\control\validate\ValidatorFactory::jclinit();
}

