// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\drop;

class NullDropCellPositionGenerator extends \org\allbinary\media\graphics\geography\map\drop\BaseDropCellPositionGenerator {
    public static bool $jci_NullDropCellPositionGenerator = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NullDropCellPositionGenerator) {
            return;
        }
        self::$jci_NullDropCellPositionGenerator = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\drop\NullDropCellPositionGenerator())->jinit_NullDropCellPositionGenerator_0();
    }

    public function initFields_NullDropCellPositionGenerator(): this {
        return $this;
    }

    public function jinit_NullDropCellPositionGenerator_0(): this {
        $this->jinit_BaseDropCellPositionGenerator_0();
        $this->initFields_NullDropCellPositionGenerator();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullDropCellPositionGenerator(): void {
    \org\allbinary\media\graphics\geography\map\drop\NullDropCellPositionGenerator::jclinit();
}

