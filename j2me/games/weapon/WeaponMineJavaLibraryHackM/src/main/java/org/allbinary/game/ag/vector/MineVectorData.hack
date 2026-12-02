// Generated Code Do Not Modify
namespace org\allbinary\game\ag\vector;

class MineVectorData extends \java\lang\Object_ {
    public static bool $jci_MineVectorData = false;
    public static dynamic $points = null;

    public static function jclinit(): void {
        if (self::$jci_MineVectorData) {
            return;
        }
        self::$jci_MineVectorData = true;
        self::$points = \JR::arr(vec[\JR::arr(vec[\JR::arr(vec[10, 5]), \JR::arr(vec[2, 6]), \JR::arr(vec[1000, 1000]), \JR::arr(vec[2, 2]), \JR::arr(vec[10, 9]), \JR::arr(vec[1000, 1000]), \JR::arr(vec[10, 2]), \JR::arr(vec[2, 9]), \JR::arr(vec[1000, 1000]), \JR::arr(vec[2, 5]), \JR::arr(vec[10, 6]), \JR::arr(vec[1000, 1000]), \JR::arr(vec[7, 9]), \JR::arr(vec[5, 2]), \JR::arr(vec[1000, 1000]), \JR::arr(vec[7, 2]), \JR::arr(vec[5, 9]), \JR::arr(vec[1000, 1000])])]);
    }

    public function initFields_MineVectorData(): this {
        return $this;
    }
    public function jinit_MineVectorData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MineVectorData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MineVectorData(): void {
    \org\allbinary\game\ag\vector\MineVectorData::jclinit();
}

