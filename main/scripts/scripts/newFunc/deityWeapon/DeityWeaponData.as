package newFunc.deityWeapon
{
   public class DeityWeaponData
   {
      
      public var specId:String;
      
      public var itemId:int;
      
      public var quality:int;
      
      public var isWear:int;
      
      public var isDefault:int = 0;
      
      public var holeOpenCount:int = 0;
      
      public var orbmentList:Array = [];
      
      public function DeityWeaponData()
      {
         super();
      }
      
      public function setQuality(param1:int) : void
      {
         switch(param1 - 96)
         {
            case 0:
               quality = 2;
               break;
            case 2:
               quality = 3;
               break;
            case 4:
               quality = 4;
               break;
            default:
               quality = 1;
         }
      }
      
      public function getInlayCount() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.orbmentList.length)
         {
            if(this.orbmentList[_loc2_] > 0)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getGrowUp() : Number
      {
         switch(this.quality - 1)
         {
            case 0:
               return 0.94;
            case 1:
               return 0.96;
            case 2:
               return 0.98;
            case 3:
               return 1;
            default:
               return 0;
         }
      }
   }
}

