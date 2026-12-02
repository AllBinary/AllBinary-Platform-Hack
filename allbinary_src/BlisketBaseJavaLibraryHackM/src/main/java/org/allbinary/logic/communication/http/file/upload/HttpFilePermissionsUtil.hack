// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\file\upload;

class HttpFilePermissionsUtil extends \java\lang\Object_ {
    public static bool $jci_HttpFilePermissionsUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HttpFilePermissionsUtil) {
            return;
        }
        self::$jci_HttpFilePermissionsUtil = true;
        self::$instance = (new \org\allbinary\logic\communication\http\file\upload\HttpFilePermissionsUtil())->jinit_HttpFilePermissionsUtil_0();
    }

    public function initFields_HttpFilePermissionsUtil(): this {
        return $this;
    }

    public function jinit_HttpFilePermissionsUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HttpFilePermissionsUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function create_1(dynamic $path): void {
        $file = \org\allbinary\logic\io\file\AbFile::createAbFileFromAbPath_1($path);
        if ((!$file->isFile_0())) {
            $file->createNewFile_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_HttpFilePermissionsUtil(): void {
    \org\allbinary\logic\communication\http\file\upload\HttpFilePermissionsUtil::jclinit();
}

