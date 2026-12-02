// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\life;

class LifeResources extends \java\lang\Object_ {
    public dynamic $RESOURCE = null;
    public static bool $jci_LifeResources = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_LifeResources) {
            return;
        }
        self::$jci_LifeResources = true;
        self::$SINGLETON = (new \org\allbinary\game\ag\layer\pickup\life\LifeResources())->jinit_LifeResources_0();
    }

    public function initFields_LifeResources(): this {
        $this->RESOURCE = 'life_drop_20_by_20.png';
        return $this;
    }
    public function jinit_LifeResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LifeResources();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_LifeResources(): void {
    \org\allbinary\game\ag\layer\pickup\life\LifeResources::jclinit();
}

