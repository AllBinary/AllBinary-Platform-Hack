// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css;

class CssElementValidationFactory extends \java\lang\Object_ {
    public static bool $jci_CssElementValidationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CssElementValidationFactory) {
            return;
        }
        self::$jci_CssElementValidationFactory = true;
    }

    public function initFields_CssElementValidationFactory(): this {
        return $this;
    }
    public function jinit_CssElementValidationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CssElementValidationFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $node): dynamic {
        return (new \org\allbinary\logic\visual\dhtml\style\css\CssElementValidation())->jinit_CssElementValidation_1($node);
    }
}

<<__DynamicallyCallable>>
function jclinit_CssElementValidationFactory(): void {
    \org\allbinary\logic\visual\dhtml\style\css\CssElementValidationFactory::jclinit();
}

