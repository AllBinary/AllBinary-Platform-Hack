// Generated Code Do Not Modify
namespace org\apache\xmlrpc;

class XmlRpcClient extends \java\lang\Object_ implements \org\apache\xmlrpc\XmlRpcHandler {
    public dynamic $url = null;
    public static bool $jci_XmlRpcClient = false;

    public static function jclinit(): void {
        if (self::$jci_XmlRpcClient) {
            return;
        }
        self::$jci_XmlRpcClient = true;
    }

    public function initFields_XmlRpcClient(): this {
        return $this;
    }
    public function jinit_XmlRpcClient_1(dynamic $url): this {
        $this->jinit_Object_0();
        $this->initFields_XmlRpcClient();
        $this->url = (new \java\net\URL())->jinit_URL_1($url);
        return $this;
    }
    public function getURL_0(): dynamic {
        return $this->url;
    }
    public function setBasicAuthentication_2(dynamic $user, dynamic $password): void {
    }
    public function execute_2(dynamic $method, dynamic $params): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }
    public function executeWithCrypt_3(dynamic $method, dynamic $params, dynamic $cryptInterface): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlRpcClient(): void {
    \org\apache\xmlrpc\XmlRpcClient::jclinit();
}

