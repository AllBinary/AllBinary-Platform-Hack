// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file\visitor;

class IncludeFileExtensionsBooleanFileVisitor extends \org\allbinary\logic\io\file\visitor\BooleanFileVisitor {
    public static bool $jci_IncludeFileExtensionsBooleanFileVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_IncludeFileExtensionsBooleanFileVisitor) {
            return;
        }
        self::$jci_IncludeFileExtensionsBooleanFileVisitor = true;
    }

    public function initFields_IncludeFileExtensionsBooleanFileVisitor(): this {
        return $this;
    }
    public function jinit_IncludeFileExtensionsBooleanFileVisitor_1(dynamic $filterStringBasicArrayList): this {
        $this->jinit_BooleanFileVisitor_1($filterStringBasicArrayList);
        $this->initFields_IncludeFileExtensionsBooleanFileVisitor();
        return $this;
    }
    public function visit_1_AbFile(dynamic $file): dynamic {
        if (($this->getFilterStringBasicArrayList_0()->size_0() == 0)) {
            return false;
        }
        return parent::visit_1_AbFile($file);
    }
    public function visit_2(dynamic $file, dynamic $fileNameString): dynamic {
        $fileNameAndExtension = $file->getPath_0();
        if ((\JS::length_0($fileNameAndExtension) > \JS::length_0($fileNameString))) {
            $startIndex = \JR::i32(\JS::length_0($fileNameAndExtension) - \JS::length_0($fileNameString));
            $fileName = \JS::substring_1($fileNameAndExtension, $startIndex);
            if ((\JS::compareTo_1($fileName, $fileNameString) == 0)) {
                return true;
            }
        }
        return false;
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
function jclinit_IncludeFileExtensionsBooleanFileVisitor(): void {
    \org\allbinary\logic\io\file\visitor\IncludeFileExtensionsBooleanFileVisitor::jclinit();
}

