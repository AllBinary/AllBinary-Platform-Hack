// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\actions\script\condition\processors\output;

class ProfileActionScriptOutputFactory extends \java\lang\Object_ {
    public static bool $jci_ProfileActionScriptOutputFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ProfileActionScriptOutputFactory) {
            return;
        }
        self::$jci_ProfileActionScriptOutputFactory = true;
    }

    public function initFields_ProfileActionScriptOutputFactory(): this {
        return $this;
    }
    public function jinit_ProfileActionScriptOutputFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ProfileActionScriptOutputFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $node): dynamic {
        $profileActionScriptOutputInterface = \JR::nul();
        if ((\org\allbinary\data\tree\dom\DomSearchHelper::getNodeNoThrow_2(\org\allbinary\input\automation\module\actions\script\condition\processors\output\ImageActionScriptOutputData::$NAME, $node->getChildNodes_0()) !== null)) {
            $profileActionScriptOutputInterface = (new \org\allbinary\input\automation\module\actions\script\condition\processors\output\ImageActionScriptOutput())->jinit_ImageActionScriptOutput_1($node);
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Such ActionScript Output'));
        }
        return $profileActionScriptOutputInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_ProfileActionScriptOutputFactory(): void {
    \org\allbinary\input\automation\module\actions\script\condition\processors\output\ProfileActionScriptOutputFactory::jclinit();
}

