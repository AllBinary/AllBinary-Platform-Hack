// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\echo\response;

class EchoResponseTypeThreeData extends \java\lang\Object_ {
    public static bool $jci_EchoResponseTypeThreeData = false;
    public static dynamic $NAME = 'ECHOTYPE3';

    public static function jclinit(): void {
        if (self::$jci_EchoResponseTypeThreeData) {
            return;
        }
        self::$jci_EchoResponseTypeThreeData = true;
    }

    public function initFields_EchoResponseTypeThreeData(): this {
        return $this;
    }
    public function jinit_EchoResponseTypeThreeData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EchoResponseTypeThreeData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_EchoResponseTypeThreeData(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\echo\response\EchoResponseTypeThreeData::jclinit();
}

