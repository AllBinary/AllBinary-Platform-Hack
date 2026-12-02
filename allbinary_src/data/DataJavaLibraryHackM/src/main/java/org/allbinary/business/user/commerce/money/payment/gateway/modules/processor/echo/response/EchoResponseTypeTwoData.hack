// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\echo\response;

class EchoResponseTypeTwoData extends \java\lang\Object_ {
    public static bool $jci_EchoResponseTypeTwoData = false;
    public static dynamic $NAME = 'ECHOTYPE2';

    public static function jclinit(): void {
        if (self::$jci_EchoResponseTypeTwoData) {
            return;
        }
        self::$jci_EchoResponseTypeTwoData = true;
    }

    public function initFields_EchoResponseTypeTwoData(): this {
        return $this;
    }
    public function jinit_EchoResponseTypeTwoData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EchoResponseTypeTwoData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_EchoResponseTypeTwoData(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\echo\response\EchoResponseTypeTwoData::jclinit();
}

