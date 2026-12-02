// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class CellPositionFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $NONE = null;
    public dynamic $cellPositionArray = null;
    public int $columns = 0;
    public int $rows = 0;
    public static bool $jci_CellPositionFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_CellPositionFactory) {
            return;
        }
        self::$jci_CellPositionFactory = true;
        self::$SINGLETON = (new \org\allbinary\graphics\CellPositionFactory())->jinit_CellPositionFactory_0();
    }

    public function initFields_CellPositionFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->NONE = (new \org\allbinary\graphics\CellPosition())->jinit_CellPosition_4(-1, -1, -1, -1);
        $this->cellPositionArray = \JR::newArray2(0, 0, null);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_CellPositionFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CellPositionFactory();
        return $this;
    }
    public function init_2(int $columns, int $rows): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Init: columns: ');
        $stringBuffer->appendint_1($columns);
        $stringBuffer->append_1(' rows: ');
        $stringBuffer->appendint_1($rows);
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $commonStrings->INIT);
        $this->cellPositionArray = \JR::newArray2($columns, $rows, null);
        $this->columns = $columns;
        $this->rows = $rows;
        $column = 0;
        for (; ($column < $columns); $column = \JR::i32($column + 1)) {
            $row = 0;
            for (; ($row < $rows); $row = \JR::i32($row + 1)) {
                $this->createInstance_2($column, $row);
            }
        }
    }
    public function getInstanceColRow_2(int $i_column, int $i_row): dynamic {
        try {
            return $this->cellPositionArray->a[$i_column]->a[$i_row];
        } catch (\Throwable $jxN68403) {
            $jcN68403 = \JR::caught($jxN68403);
            if (($jcN68403 is \java\lang\Exception)) {
                $e = $jcN68403;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('columns: ')->appendint_1($this->getColumns_0())->append_1(' rows: ')->appendint_1($this->getRows_0())->append_1(' col: ')->appendint_1($i_column)->append_1(' row: ')->appendint_1($i_row)->toString_0(), $this, $commonStrings->GET_INSTANCE, $e);
            return $this->NONE;
            } else {
                throw $jxN68403;
            }
        }
    }
    public function createInstance_2(int $i_column, int $i_row): dynamic {
        $cellPositionCanBeNull = $this->cellPositionArray->a[$i_column]->a[$i_row];
        if (($cellPositionCanBeNull === null)) {
            $cellPositionCanBeNull = (new \org\allbinary\graphics\CellPosition())->jinit_CellPosition_4($i_column, $i_row, $this->columns, $this->rows);
            $this->cellPositionArray->a[$i_column]->a[$i_row] = $cellPositionCanBeNull;
        }
        return $cellPositionCanBeNull;
    }
    public function getColumns_0(): int {
        return $this->columns;
    }
    public function getRows_0(): int {
        return $this->rows;
    }
}

<<__DynamicallyCallable>>
function jclinit_CellPositionFactory(): void {
    \org\allbinary\graphics\CellPositionFactory::jclinit();
}

