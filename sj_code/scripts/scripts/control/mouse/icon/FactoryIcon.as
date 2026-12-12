package control.mouse.icon
{
   import control.tip.ITipControl;
   import data.AbsIconData;
   
   public class FactoryIcon
   {
      
      public function FactoryIcon()
      {
         super();
      }
      
      public static function getIconClassByType(param1:AbsIconData, param2:ITipControl, param3:int = 1) : AbsIconMove
      {
         var _loc4_:AbsIconMove = null;
         switch(param3)
         {
            case 1:
               _loc4_ = new IconBase(param1,param2);
               break;
            case 2:
               _loc4_ = new IconMail(param1,param2);
               break;
            case 3:
               _loc4_ = new IconTrade(param1,param2);
               break;
            case 4:
               _loc4_ = new IconBooth(param1,param2);
               break;
            case 5:
               break;
            case 6:
               _loc4_ = new IconPackage(param1,param2);
               break;
            case 7:
               _loc4_ = new IconSoulPackage(param1,param2);
               break;
            case 8:
               _loc4_ = new IconBase(param1,param2);
         }
         return _loc4_;
      }
   }
}

