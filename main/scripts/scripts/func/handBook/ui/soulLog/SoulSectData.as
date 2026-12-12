package func.handBook.ui.soulLog
{
   import flash.utils.ByteArray;
   
   public class SoulSectData
   {
      
      public var sectId:int;
      
      public var soulId:int;
      
      public var quality:int;
      
      public function SoulSectData()
      {
         super();
      }
      
      public function initData(param1:ByteArray) : void
      {
         this.soulId = param1.readInt();
         this.setQuality(param1.readInt());
         this.sectId = param1.readInt();
      }
      
      public function resetData(param1:int, param2:int, param3:*) : void
      {
         this.soulId = param1;
         this.sectId = param3;
         this.setQuality(param2);
      }
      
      private function setQuality(param1:*) : void
      {
         switch(param1)
         {
            case 94:
               this.quality = 1;
               break;
            case 96:
               this.quality = 2;
               break;
            case 98:
               this.quality = 3;
               break;
            case 100:
               this.quality = 4;
         }
      }
   }
}

