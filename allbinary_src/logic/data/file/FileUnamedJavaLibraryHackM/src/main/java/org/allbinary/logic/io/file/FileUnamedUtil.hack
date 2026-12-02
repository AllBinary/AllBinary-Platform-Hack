// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class FileUnamedUtil extends \java\lang\Object_ {
    public dynamic $commonSeps = null;
    public static bool $jci_FileUnamedUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FileUnamedUtil) {
            return;
        }
        self::$jci_FileUnamedUtil = true;
        self::$instance = (new \org\allbinary\logic\io\file\FileUnamedUtil())->jinit_FileUnamedUtil_0();
    }

    public function initFields_FileUnamedUtil(): this {
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        return $this;
    }

    public function jinit_FileUnamedUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileUnamedUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_1(dynamic $string): dynamic {
        $simplifiedString = \JS::toLowerCase_0($string);
        $simplifiedString = \JS::replace_2($simplifiedString, $this->commonSeps->SPACE, $this->commonSeps->UNDERSCORE);
        $simplifiedString = \JS::replace_2($simplifiedString, $this->commonSeps->DASH, $this->commonSeps->UNDERSCORE);
        return $simplifiedString;
    }
}

<<__DynamicallyCallable>>
function jclinit_FileUnamedUtil(): void {
    \org\allbinary\logic\io\file\FileUnamedUtil::jclinit();
}

