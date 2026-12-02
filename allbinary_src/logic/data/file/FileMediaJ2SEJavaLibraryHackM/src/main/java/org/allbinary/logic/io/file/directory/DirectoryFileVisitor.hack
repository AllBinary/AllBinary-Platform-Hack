// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file\directory;

class DirectoryFileVisitor extends \java\lang\Object_ implements \org\allbinary\logic\util\visitor\VisitorInterface, \java\io\FileFilter {
    public static bool $jci_DirectoryFileVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_DirectoryFileVisitor) {
            return;
        }
        self::$jci_DirectoryFileVisitor = true;
    }

    public function initFields_DirectoryFileVisitor(): this {
        return $this;
    }
    public function jinit_DirectoryFileVisitor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DirectoryFileVisitor();
        return $this;
    }
    public function accept_1(dynamic $arg0): bool {
        return \JN::booleanValue_0(($this->visit_1($arg0)));
    }
    public function visit_1(dynamic $anyType): dynamic {
        $file = $anyType;
        $index = 1;
        $aFile = $file->getParentFile_0();
        while (((\JR::setL(inout $aFile, $aFile->getParentFile_0())) !== null)) {
            $index = \JR::i32($index + 1);
        }
        if (($file->isDirectory_0() && ($index < 5))) {
            return true;
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_DirectoryFileVisitor(): void {
    \org\allbinary\logic\io\file\directory\DirectoryFileVisitor::jclinit();
}

