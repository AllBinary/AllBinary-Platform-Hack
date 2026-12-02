// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\tax\components;

class TaxData extends \java\lang\Object_ {
    public static bool $jci_TaxData = false;
    public static dynamic $NAME = 'TAX_NAME';
    public static dynamic $RATE = 'TAX_RATE';

    public static function jclinit(): void {
        if (self::$jci_TaxData) {
            return;
        }
        self::$jci_TaxData = true;
    }

    public function initFields_TaxData(): this {
        return $this;
    }
    public function jinit_TaxData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TaxData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TaxData(): void {
    \org\allbinary\business\user\commerce\money\tax\components\TaxData::jclinit();
}

