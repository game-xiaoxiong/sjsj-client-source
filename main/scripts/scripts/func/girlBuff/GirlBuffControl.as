package func.girlBuff
{
   import control.buff.BuffControl;
   import data.GameData;
   import data.PlayerData;
   import data.soul.SoulSlotXmlData;
   import utils.DateManage;
   
   public class GirlBuffControl
   {
      
      private static var g_instance:GirlBuffControl;
      
      public function GirlBuffControl()
      {
         super();
      }
      
      public static function getInstance() : GirlBuffControl
      {
         if(!g_instance)
         {
            g_instance = new GirlBuffControl();
         }
         return g_instance;
      }
      
      public function addBuffToPlayer(param1:PlayerData) : void
      {
         var _loc2_:* = null;
         var _loc3_:int = 0;
      }
   }
}

