package data.mentalMethod
{
   public class MentalMethodData
   {
      
      public var specId:String;
      
      public var itemId:int;
      
      public var quality:int;
      
      public var isWear:int;
      
      public var entryList:Array = [];
      
      public function MentalMethodData()
      {
         super();
      }
      
      public function setQuality(param1:int) : void
      {
         switch(param1)
         {
            case 96:
               this.quality = 2;
               break;
            case 98:
               this.quality = 3;
               break;
            case 100:
               this.quality = 4;
               break;
            case 102:
               this.quality = 5;
               break;
            default:
               this.quality = 1;
         }
      }
   }
}

