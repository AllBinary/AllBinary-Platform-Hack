// Generated Code Do Not Modify
namespace org\allbinary\game\resource;

class ResourceLoadingLevel extends \java\lang\Object_ {
    public dynamic $name = null;
    public int $level = 0;
    public static bool $jci_ResourceLoadingLevel = false;

    public static function jclinit(): void {
        if (self::$jci_ResourceLoadingLevel) {
            return;
        }
        self::$jci_ResourceLoadingLevel = true;
    }

    public function initFields_ResourceLoadingLevel(): this {
        return $this;
    }
    public function jinit_ResourceLoadingLevel_2(dynamic $name, int $level): this {
        $this->jinit_Object_0();
        $this->initFields_ResourceLoadingLevel();
        $this->name = $name;
        $this->level = $level;
        return $this;
    }
    public function getLevel_0(): int {
        return $this->level;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_ResourceLoadingLevel(): void {
    \org\allbinary\game\resource\ResourceLoadingLevel::jclinit();
}

