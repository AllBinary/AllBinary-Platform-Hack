// Generated Code Do Not Modify
namespace org\apache\xmlrpc;

class NullXmlRpcHandler extends \java\lang\Object_ implements \org\apache\xmlrpc\XmlRpcHandler {
    public static bool $jci_NullXmlRpcHandler = false;
    public static dynamic $NULL_XML_RPC_HANDLER = null;

    public static function jclinit(): void {
        if (self::$jci_NullXmlRpcHandler) {
            return;
        }
        self::$jci_NullXmlRpcHandler = true;
        self::$NULL_XML_RPC_HANDLER = (new \org\apache\xmlrpc\NullXmlRpcHandler())->jinit_NullXmlRpcHandler_0();
    }

    public function initFields_NullXmlRpcHandler(): this {
        return $this;
    }

    public function jinit_NullXmlRpcHandler_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullXmlRpcHandler();
        return $this;
    }
    public function execute_2(dynamic $method, dynamic $params): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullXmlRpcHandler(): void {
    \org\apache\xmlrpc\NullXmlRpcHandler::jclinit();
}

