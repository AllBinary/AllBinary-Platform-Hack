// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file\directory;

class DirectoryOrIncludeFileExtensionBooleanFileVisitor extends \org\allbinary\logic\io\file\visitor\IncludeFileExtensionsBooleanFileVisitor {
    public dynamic $includesString = null;
    public static bool $jci_DirectoryOrIncludeFileExtensionBooleanFileVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_DirectoryOrIncludeFileExtensionBooleanFileVisitor) {
            return;
        }
        self::$jci_DirectoryOrIncludeFileExtensionBooleanFileVisitor = true;
    }

    public function initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor(): this {
        return $this;
    }
    public function jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(dynamic $filterStringBasicArrayList): this {
        $this->jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList);
        $this->initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor();
        $this->includesString = null;
        return $this;
    }
    public function jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(dynamic $filterStringBasicArrayList, dynamic $includesString): this {
        $this->jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList);
        $this->initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor();
        $this->includesString = $includesString;
        return $this;
    }
    public function visit_1_AbFile(dynamic $file): dynamic {
        if ($file->isDirectory_0()) {
            return true;
        }
        if ((($this->includesString === null) || (\JS::indexOf_1($file->getAbsolutePath_0(), $this->includesString) >= 0))) {
            return parent::visit_1_AbFile($file);
        } else {
            return false;
        }
    }
    public function visit_1_Any(dynamic $a1): dynamic {
        return \JR::dyn((new \ReflectionMethod(parent::class, 'visit_1_Any'))->invoke($this, $a1));
    }
    public function visit_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'AbFile') || $a1 === null)) {
            return $this->visit_1_AbFile($a1);
        }
        return $this->visit_1_Any($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor(): void {
    \org\allbinary\logic\io\file\directory\DirectoryOrIncludeFileExtensionBooleanFileVisitor::jclinit();
}

