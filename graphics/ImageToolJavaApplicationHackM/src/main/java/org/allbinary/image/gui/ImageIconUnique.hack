// Generated Code Do Not Modify
namespace org\allbinary\image\gui;

class ImageIconUnique extends \org\allbinary\image\gui\ImageIcon {
    public int $id = 0;
    public static bool $jci_ImageIconUnique = false;

    public static function jclinit(): void {
        if (self::$jci_ImageIconUnique) {
            return;
        }
        self::$jci_ImageIconUnique = true;
    }

    public function initFields_ImageIconUnique(): this {
        return $this;
    }
    public function jinit_ImageIconUnique_2(dynamic $bufferedImage, int $index): this {
        $this->jinit_ImageIcon_1($bufferedImage);
        $this->initFields_ImageIconUnique();
        $this->setId_1($index);
        return $this;
    }
    public function getId_0(): int {
        return $this->id;
    }
    public function setId_1(int $id): void {
        $this->id = $id;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageIconUnique(): void {
    \org\allbinary\image\gui\ImageIconUnique::jclinit();
}

