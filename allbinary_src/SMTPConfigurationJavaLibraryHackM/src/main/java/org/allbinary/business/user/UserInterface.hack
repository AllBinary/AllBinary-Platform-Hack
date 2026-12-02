// Generated Code Do Not Modify
namespace org\allbinary\business\user;

interface UserInterface extends \org\allbinary\data\tables\TableMappingInterface, \org\allbinary\logic\control\validate\ValidationInterface {
}

class UserInterface_jstatics {
    public static bool $jci_UserInterface = false;

    public static function jclinit(): void {
        if (self::$jci_UserInterface) {
            return;
        }
        self::$jci_UserInterface = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserInterface(): void {
    \org\allbinary\business\user\UserInterface_jstatics::jclinit();
}

