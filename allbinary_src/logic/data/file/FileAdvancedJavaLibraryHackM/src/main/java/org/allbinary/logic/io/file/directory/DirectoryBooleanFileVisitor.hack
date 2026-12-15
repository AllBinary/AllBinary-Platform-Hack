// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file\directory;

class DirectoryBooleanFileVisitor extends \java\lang\Object_ implements \org\allbinary\logic\util\visitor\VisitorInterface {
    public static bool $jci_DirectoryBooleanFileVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_DirectoryBooleanFileVisitor) {
            return;
        }
        self::$jci_DirectoryBooleanFileVisitor = true;
    }

    public function initFields_DirectoryBooleanFileVisitor(): this {
        return $this;
    }
    public function jinit_DirectoryBooleanFileVisitor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DirectoryBooleanFileVisitor();
        return $this;
    }
    public function visit_1_Any(dynamic $anyType): dynamic {
        return $this->visit_1($anyType);
    }
    public function visit_1_AbFile(dynamic $file): dynamic {
        if ($file->isDirectory_0()) {
            return true;
        }
        return false;
    }
    public function visit_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'AbFile') || $a1 === null)) {
            return $this->visit_1_AbFile($a1);
        }
        return $this->visit_1_Any($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_DirectoryBooleanFileVisitor(): void {
    \org\allbinary\logic\io\file\directory\DirectoryBooleanFileVisitor::jclinit();
}

