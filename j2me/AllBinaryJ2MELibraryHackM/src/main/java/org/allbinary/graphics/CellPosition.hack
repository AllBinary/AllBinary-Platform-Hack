// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class CellPosition extends \org\allbinary\graph\V {
    public int $id = 0;
    public int $column = 0;
    public int $row = 0;
    public static bool $jci_CellPosition = false;

    public static function jclinit(): void {
        if (self::$jci_CellPosition) {
            return;
        }
        self::$jci_CellPosition = true;
    }

    public function initFields_CellPosition(): this {
        return $this;
    }
    public function jinit_CellPosition_4(int $column, int $row, int $columns, int $rows): this {
        $this->jinit_V_0();
        $this->initFields_CellPosition();
        $this->column = $column;
        $this->row = $row;
        $this->id = \JR::i32((\JR::i32($row * $columns)) + $column);
        return $this;
    }
    public function getColumn_0(): int {
        return $this->column;
    }
    public function getRow_0(): int {
        return $this->row;
    }
    public function toString_0(): dynamic {
        return \org\allbinary\graphics\CellPosition::toStringColRow_2($this->getColumn_0(), $this->getRow_0());
    }
    public static function toStringCellPosition_1(dynamic $basicGeographicMapCellPosition): dynamic {
        return \org\allbinary\graphics\CellPosition::toStringColRow_2($basicGeographicMapCellPosition->getColumn_0(), $basicGeographicMapCellPosition->getRow_0());
    }
    public static function toStringColRow_2(int $i_column, int $i_row): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $stringBuffer->append_1($commonSeps->PARENTHESIS_OPEN);
        $stringBuffer->appendint_1($i_column);
        $stringBuffer->append_1($commonSeps->COMMA);
        $stringBuffer->appendint_1($i_row);
        $stringBuffer->append_1($commonSeps->PARENTHESIS_CLOSE);
        return $stringBuffer->toString_0();
    }
    public function getId_0(): int {
        return $this->id;
    }
}

<<__DynamicallyCallable>>
function jclinit_CellPosition(): void {
    \org\allbinary\graphics\CellPosition::jclinit();
}

