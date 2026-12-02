// Generated Code Do Not Modify
namespace org\allbinary\media\image\analysis;

class ColorAverage extends \java\lang\Object_ {
    public num $avgRed = 0.0;
    public num $avgGreen = 0.0;
    public num $avgBlue = 0.0;
    public static bool $jci_ColorAverage = false;

    public static function jclinit(): void {
        if (self::$jci_ColorAverage) {
            return;
        }
        self::$jci_ColorAverage = true;
    }

    public function initFields_ColorAverage(): this {
        return $this;
    }
    public function jinit_ColorAverage_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorAverage();
        $this->setAvgRed_1(0);
        $this->setAvgGreen_1(0);
        $this->setAvgBlue_1(0);
        return $this;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('getAvgRed(): ');
        $stringBuffer->appendfloat_1($this->getAvgRed_0());
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        $stringBuffer->append_1('getAvgRed(): ');
        $stringBuffer->appendfloat_1($this->getAvgRed_0());
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        $stringBuffer->append_1('getAvgGreen(): ');
        $stringBuffer->appendfloat_1($this->getAvgGreen_0());
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        return $stringBuffer->toString_0();
    }
    public function getAvgRed_0(): num {
        return $this->avgRed;
    }
    public function setAvgRed_1(num $avgRed): void {
        $this->avgRed = $avgRed;
    }
    public function getAvgGreen_0(): num {
        return $this->avgGreen;
    }
    public function setAvgGreen_1(num $avgGreen): void {
        $this->avgGreen = $avgGreen;
    }
    public function getAvgBlue_0(): num {
        return $this->avgBlue;
    }
    public function setAvgBlue_1(num $avgBlue): void {
        $this->avgBlue = $avgBlue;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorAverage(): void {
    \org\allbinary\media\image\analysis\ColorAverage::jclinit();
}

