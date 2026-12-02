// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonLocationHelper extends \java\lang\Object_ {
    public int $totalColumns = 0;
    public int $totalRows = 0;
    public int $columnsRemainder = 0;
    public int $rowsRemainder = 0;
    public int $columnsRemainderHalf = 0;
    public int $rowsRemainderHalf = 0;
    public static bool $jci_TouchButtonLocationHelper = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonLocationHelper) {
            return;
        }
        self::$jci_TouchButtonLocationHelper = true;
    }

    public function initFields_TouchButtonLocationHelper(): this {
        return $this;
    }
    public function jinit_TouchButtonLocationHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchButtonLocationHelper();
        $buttonSize = \org\allbinary\input\motion\button\CommonButtons::getInstance_0()->STANDARD_BUTTON_SIZE;
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->totalColumns = \java\lang\Math::round_1(\JR::f32(\JR::ddiv(\JR::f32($displayInfo->getLastWidth_0()), \JR::f32($buttonSize))));
        $this->totalRows = \java\lang\Math::round_1(\JR::f32(\JR::ddiv(\JR::f32($displayInfo->getLastHeight_0()), \JR::f32($buttonSize))));
        $this->columnsRemainder = \JR::irem($displayInfo->getLastWidth_0(), $buttonSize);
        $this->columnsRemainderHalf = (\JR::shr($this->columnsRemainder, 1));
        $this->rowsRemainder = \JR::irem($displayInfo->getLastHeight_0(), $buttonSize);
        $this->rowsRemainderHalf = (\JR::shr($this->rowsRemainder, 1));
        return $this;
    }
    public function getTotalColumns_0(): int {
        return $this->totalColumns;
    }
    public function getTotalRows_0(): int {
        return $this->totalRows;
    }
    public function getColumnsRemainder_0(): int {
        return $this->columnsRemainder;
    }
    public function getRowsRemainder_0(): int {
        return $this->rowsRemainder;
    }
    public function getColumnsRemainderHalf_0(): int {
        return $this->columnsRemainderHalf;
    }
    public function getRowsRemainderHalf_0(): int {
        return $this->rowsRemainderHalf;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('totalColumns: ');
        $stringBuffer->appendint_1($this->totalColumns);
        $stringBuffer->append_1(' totalRows: ');
        $stringBuffer->appendint_1($this->totalRows);
        $stringBuffer->append_1(' columnsRemainder: ');
        $stringBuffer->appendint_1($this->columnsRemainder);
        $stringBuffer->append_1(' rowsRemainder: ');
        $stringBuffer->appendint_1($this->rowsRemainder);
        $stringBuffer->append_1(' columnsRemainderHalf: ');
        $stringBuffer->appendint_1($this->columnsRemainderHalf);
        $stringBuffer->append_1(' rowsRemainderHalf: ');
        $stringBuffer->appendint_1($this->rowsRemainderHalf);
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonLocationHelper(): void {
    \org\allbinary\input\motion\button\TouchButtonLocationHelper::jclinit();
}

