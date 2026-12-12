package ui.room
{
   public class RoomData
   {
      
      public static const ADVENTURE_STORY:int = 1;
      
      public static const ADVENTURE_TEAM:int = 2;
      
      public static const COMPETE:int = 3;
      
      public var serialNumber:int;
      
      public var type:int;
      
      public var name:String;
      
      public var sceneId:int;
      
      public function RoomData(param1:int, param2:int, param3:String, param4:int)
      {
         super();
         this.serialNumber = param1;
         this.type = param2;
         this.name = param3;
         this.sceneId = param4;
      }
      
      public function get panelType() : int
      {
         if(this.type > 100000)
         {
            if(this.type % 10 == 1)
            {
               return 1;
            }
            return 2;
         }
         return 3;
      }
   }
}

