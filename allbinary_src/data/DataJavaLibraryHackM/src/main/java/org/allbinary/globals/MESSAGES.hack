// Generated Code Do Not Modify
namespace org\allbinary\globals;

class MESSAGES extends \java\lang\Object_ {
    public static bool $jci_MESSAGES = false;
    public static dynamic $CONTACTADMIN = 'Please contact the administrator.';

    public static function jclinit(): void {
        if (self::$jci_MESSAGES) {
            return;
        }
        self::$jci_MESSAGES = true;
    }

    public function initFields_MESSAGES(): this {
        return $this;
    }
    public function jinit_MESSAGES_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MESSAGES();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MESSAGES(): void {
    \org\allbinary\globals\MESSAGES::jclinit();
}

