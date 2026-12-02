// Generated Code Do Not Modify
namespace org\allbinary\media\image\filter;

class ImageFileFilter extends \javax\swing\filechooser\FileFilter {
    public static bool $jci_ImageFileFilter = false;

    public static function jclinit(): void {
        if (self::$jci_ImageFileFilter) {
            return;
        }
        self::$jci_ImageFileFilter = true;
    }

    public function initFields_ImageFileFilter(): this {
        return $this;
    }

    public function jinit_ImageFileFilter_0(): this {
        $this->jinit_FileFilter_0();
        $this->initFields_ImageFileFilter();
        return $this;
    }
    public function accept_1(dynamic $f): bool {
        if ($f->isDirectory_0()) {
            return true;
        }
        $s = $f->getName_0();
        $i = \JS::lastIndexOf_1($s, 46);
        if ((($i > 0) && ($i < \JR::i32(\JS::length_0($s) - 1)))) {
            $ext = \JS::toLowerCase_0(\JS::substring_1($s, \JR::i32($i + 1)));
            if ((\JS::equals_1($ext, 'jpg') || \JS::equals_1($ext, 'jpeg'))) {
                return true;
            }
        }
        return false;
    }
    public function getDescription_0(): dynamic {
        return 'Accepts .jpg and .jpeg files';
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageFileFilter(): void {
    \org\allbinary\media\image\filter\ImageFileFilter::jclinit();
}

