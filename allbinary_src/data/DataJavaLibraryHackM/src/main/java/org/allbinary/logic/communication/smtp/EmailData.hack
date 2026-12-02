// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp;

class EmailData extends \java\lang\Object_ {
    public static bool $jci_EmailData = false;
    public static dynamic $SERVER = 'EMAIL_SERVER';
    public static dynamic $NAME = 'EMAIL_NAME';
    public static dynamic $FROM = 'EMAIL_FROM';
    public static dynamic $TO = 'EMAIL_TO';
    public static dynamic $CC = 'EMAIL_CC';
    public static dynamic $BCC = 'EMAIL_BCC';
    public static dynamic $SUBJECT = 'EMAIL_SUBJECT';
    public static dynamic $CONTENT = 'EMAIL_CONTENT';

    public static function jclinit(): void {
        if (self::$jci_EmailData) {
            return;
        }
        self::$jci_EmailData = true;
    }

    public function initFields_EmailData(): this {
        return $this;
    }
    public function jinit_EmailData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EmailData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_EmailData(): void {
    \org\allbinary\logic\communication\smtp\EmailData::jclinit();
}

