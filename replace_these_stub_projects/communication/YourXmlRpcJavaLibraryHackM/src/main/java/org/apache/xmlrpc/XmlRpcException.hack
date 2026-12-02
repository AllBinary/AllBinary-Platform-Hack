// Generated Code Do Not Modify
namespace org\apache\xmlrpc;

class XmlRpcException extends \java\lang\Exception {
    public static bool $jci_XmlRpcException = false;

    public static function jclinit(): void {
        if (self::$jci_XmlRpcException) {
            return;
        }
        self::$jci_XmlRpcException = true;
    }

    public function initFields_XmlRpcException(): this {
        return $this;
    }
    public function jinit_XmlRpcException_2(int $code, dynamic $message): this {
        $this->jinit_Exception_1($message);
        $this->initFields_XmlRpcException();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlRpcException(): void {
    \org\apache\xmlrpc\XmlRpcException::jclinit();
}

