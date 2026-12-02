// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request;

class HttpRequestUtil extends \java\lang\Object_ {
    public static bool $jci_HttpRequestUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HttpRequestUtil) {
            return;
        }
        self::$jci_HttpRequestUtil = true;
        self::$instance = (new \org\allbinary\logic\communication\http\request\HttpRequestUtil())->jinit_HttpRequestUtil_0();
    }

    public function initFields_HttpRequestUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_HttpRequestUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HttpRequestUtil();
        return $this;
    }
    public function getLastSeparatorIndex_1(dynamic $requestPath): int {
        $beginIndex = \JS::lastIndexOf_1($requestPath, \org\allbinary\logic\io\path\AbPathData::getInstance_0()->SEPARATOR);
        if (($beginIndex < 0)) {
            $beginIndex = \JS::lastIndexOf_1($requestPath, "\\");
        }
        return $beginIndex;
    }
    public function generateFileName_1(dynamic $requestPath): dynamic {
        $beginIndex = $this->getLastSeparatorIndex_1($requestPath);
        if (($beginIndex < 0)) {
            return $requestPath;
        } else {
            return \JS::substring_1($requestPath, \JR::i32($beginIndex + 1));
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_HttpRequestUtil(): void {
    \org\allbinary\logic\communication\http\request\HttpRequestUtil::jclinit();
}

