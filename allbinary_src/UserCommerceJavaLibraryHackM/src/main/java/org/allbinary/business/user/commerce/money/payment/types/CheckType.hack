// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class CheckType extends \java\lang\Object_ {
    public dynamic $types = null;
    public static bool $jci_CheckType = false;

    public static function jclinit(): void {
        if (self::$jci_CheckType) {
            return;
        }
        self::$jci_CheckType = true;
    }

    public function initFields_CheckType(): this {
        $this->types = \JR::arr(vec['Check', 'Money Order', 'Cashiers Check']);
        return $this;
    }
    public function jinit_CheckType_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CheckType();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CheckType(): void {
    \org\allbinary\business\user\commerce\money\payment\types\CheckType::jclinit();
}

