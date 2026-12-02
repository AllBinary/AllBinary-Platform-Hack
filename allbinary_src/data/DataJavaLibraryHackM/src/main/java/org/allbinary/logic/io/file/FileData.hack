// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class FileData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $ISFILE = null;
    public dynamic $ISDIRECTORY = null;
    public dynamic $ISHIDDEN = null;
    public dynamic $ISABSOLUTE = null;
    public dynamic $ROOT_NAME = null;
    public dynamic $PATH = null;
    public dynamic $ABSOLUTE_PATH = null;
    public dynamic $CANONICAL_PATH = null;
    public dynamic $PARENT = null;
    public int $MINLEN = 0;
    public int $MAXLEN = 0;
    public int $MAXIMAGEFILESIZE = 0;
    public int $MINIMAGEFILESIZE = 0;
    public int $MAXDOWNLOADABLEFILESIZE = 0;
    public int $MINDOWNLOADABLEFILESIZE = 0;
    public static bool $jci_FileData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FileData) {
            return;
        }
        self::$jci_FileData = true;
        self::$instance = (new \org\allbinary\logic\io\file\FileData())->jinit_FileData_0();
    }

    public function initFields_FileData(): this {
        $this->NAME = 'FILE_NAME';
        $this->ISFILE = 'FILE_ISFILE';
        $this->ISDIRECTORY = 'FILE_ISDIRECTORY';
        $this->ISHIDDEN = 'FILE_ISHIDDEN';
        $this->ISABSOLUTE = 'FILE_ISABSOLUTE';
        $this->ROOT_NAME = 'FILE_ROOT_NAME';
        $this->PATH = 'FILE_PATH';
        $this->ABSOLUTE_PATH = 'FILE_ABSOLUTE_PATH';
        $this->CANONICAL_PATH = 'FILE_CANONICAL_PATH';
        $this->PARENT = 'FILE_PARENT';
        $this->MINLEN = 1;
        $this->MAXLEN = 120;
        $this->MAXIMAGEFILESIZE = 1048576;
        $this->MINIMAGEFILESIZE = 32;
        $this->MAXDOWNLOADABLEFILESIZE = \JR::i32(1048576 * 20);
        $this->MINDOWNLOADABLEFILESIZE = 1;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_FileData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_FileData(): void {
    \org\allbinary\logic\io\file\FileData::jclinit();
}

