// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\echo\response;

class EchoResponseTypeOneData extends \java\lang\Object_ {
    public static bool $jci_EchoResponseTypeOneData = false;
    public static dynamic $NAME = 'ECHOTYPE1';

    public static function jclinit(): void {
        if (self::$jci_EchoResponseTypeOneData) {
            return;
        }
        self::$jci_EchoResponseTypeOneData = true;
    }

    public function initFields_EchoResponseTypeOneData(): this {
        return $this;
    }
    public function jinit_EchoResponseTypeOneData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EchoResponseTypeOneData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_EchoResponseTypeOneData(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\echo\response\EchoResponseTypeOneData::jclinit();
}

