// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http;

class AcceptableResponseFactory extends \java\lang\Object_ {
    public dynamic $HTML = null;
    public dynamic $WML = null;
    public dynamic $VXML = null;
    public static bool $jci_AcceptableResponseFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AcceptableResponseFactory) {
            return;
        }
        self::$jci_AcceptableResponseFactory = true;
        self::$instance = (new \org\allbinary\logic\communication\http\AcceptableResponseFactory())->jinit_AcceptableResponseFactory_0();
    }

    public function initFields_AcceptableResponseFactory(): this {
        $this->HTML = (new \org\allbinary\logic\communication\http\AcceptableResponse())->jinit_AcceptableResponse_3('text/html', 'html', 0);
        $this->WML = (new \org\allbinary\logic\communication\http\AcceptableResponse())->jinit_AcceptableResponse_3('text/wml', 'wml', 1);
        $this->VXML = (new \org\allbinary\logic\communication\http\AcceptableResponse())->jinit_AcceptableResponse_3('text/vxml', 'vxml', 2);
        return $this;
    }

    public function jinit_AcceptableResponseFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AcceptableResponseFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_AcceptableResponseFactory(): void {
    \org\allbinary\logic\communication\http\AcceptableResponseFactory::jclinit();
}

