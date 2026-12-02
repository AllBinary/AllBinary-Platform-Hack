// Generated Code Do Not Modify
namespace org\allbinary\ag\game\vector;

class HealthVectorData extends \java\lang\Object_ {
    public static bool $jci_HealthVectorData = false;
    public static dynamic $points = null;

    public static function jclinit(): void {
        if (self::$jci_HealthVectorData) {
            return;
        }
        self::$jci_HealthVectorData = true;
        self::$points = \JR::arr(vec[\JR::arr(vec[\JR::arr(vec[2, 1]), \JR::arr(vec[3, 2]), \JR::arr(vec[3, 2]), \JR::arr(vec[4, 1]), \JR::arr(vec[4, 1]), \JR::arr(vec[5, 1]), \JR::arr(vec[5, 1]), \JR::arr(vec[6, 2]), \JR::arr(vec[6, 2]), \JR::arr(vec[6, 3]), \JR::arr(vec[6, 3]), \JR::arr(vec[3, 6]), \JR::arr(vec[3, 6]), \JR::arr(vec[0, 3]), \JR::arr(vec[0, 3]), \JR::arr(vec[0, 2]), \JR::arr(vec[0, 2]), \JR::arr(vec[1, 1]), \JR::arr(vec[1, 1]), \JR::arr(vec[2, 1]), \JR::arr(vec[1000, 1000])])]);
    }

    public function initFields_HealthVectorData(): this {
        return $this;
    }

    public function jinit_HealthVectorData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HealthVectorData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HealthVectorData(): void {
    \org\allbinary\ag\game\vector\HealthVectorData::jclinit();
}

