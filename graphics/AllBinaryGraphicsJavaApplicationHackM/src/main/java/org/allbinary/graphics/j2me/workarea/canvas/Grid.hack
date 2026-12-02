// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\canvas;

class Grid extends \java\lang\Object_ {
    public dynamic $grid = null;
    public bool $isGridOn = false;
    public bool $isGridPossible = false;
    public int $zoom = 0;
    public bool $isChanged = false;
    public static bool $jci_Grid = false;

    public static function jclinit(): void {
        if (self::$jci_Grid) {
            return;
        }
        self::$jci_Grid = true;
    }

    public function initFields_Grid(): this {
        $this->isGridOn = true;
        $this->isGridPossible = false;
        $this->zoom = 3;
        $this->isChanged = true;
        return $this;
    }
    public function jinit_Grid_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Grid();
        return $this;
    }
    public function jinit_Grid_1(dynamic $grid): this {
        $this->jinit_Object_0();
        $this->initFields_Grid();
        $this->grid = $grid->grid;
        $this->showGrid_1($grid->isGridOn);
        $this->isGridPossible = $grid->isGridPossible;
        $this->setZoom_1($grid->getZoom_0());
        return $this;
    }
    public function isGridOn_0(): bool {
        return $this->isGridOn;
    }
    public function isGridPossible_0(): bool {
        return $this->isGridPossible;
    }
    public function getGrid_0(): dynamic {
        return $this->grid;
    }
    public function getZoom_0(): int {
        return $this->zoom;
    }
    public function showGrid_1(bool $value): void {
        $this->isGridOn = $value;
    }
    public function setZoom_1(int $zoom): void {
        $this->zoom = $zoom;
        if (($this->zoom < 1)) {
            $zoom = 1;
        }
        $this->isChanged = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_Grid(): void {
    \org\allbinary\graphics\j2me\workarea\canvas\Grid::jclinit();
}

