// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageUnifierProperties extends \java\lang\Object_ {
    public dynamic $rows = null;
    public dynamic $columns = null;
    public dynamic $imageUnifierCell = null;
    public static bool $jci_ImageUnifierProperties = false;

    public static function jclinit(): void {
        if (self::$jci_ImageUnifierProperties) {
            return;
        }
        self::$jci_ImageUnifierProperties = true;
    }

    public function initFields_ImageUnifierProperties(): this {
        return $this;
    }
    public function jinit_ImageUnifierProperties_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageUnifierProperties();
        return $this;
    }
    public function getWidth_0(): int {
        return \JR::i32(\JN::intValue_0($this->getColumns_0()) * \JV::intValue_0($this->getImageUnifierCell_0()->getWidth_0()));
    }
    public function getHeight_0(): int {
        return \JR::i32(\JN::intValue_0($this->getRows_0()) * \JV::intValue_0($this->getImageUnifierCell_0()->getHeight_0()));
    }
    public function getRows_0(): dynamic {
        return $this->rows;
    }
    public function setRows_1(dynamic $rows): void {
        $this->rows = $rows;
    }
    public function getColumns_0(): dynamic {
        return $this->columns;
    }
    public function setColumns_1(dynamic $columns): void {
        $this->columns = $columns;
    }
    public function getImageUnifierCell_0(): dynamic {
        return $this->imageUnifierCell;
    }
    public function setImageUnifierCell_1(dynamic $imageUnifierCell): void {
        $this->imageUnifierCell = $imageUnifierCell;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageUnifierProperties(): void {
    \org\allbinary\media\image\ImageUnifierProperties::jclinit();
}

