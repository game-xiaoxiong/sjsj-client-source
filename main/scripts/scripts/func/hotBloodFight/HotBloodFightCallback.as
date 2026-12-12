package func.hotBloodFight
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.topButton.TopButtonControl;
   
   public class HotBloodFightCallback
   {
      
      public function HotBloodFightCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30336,receiveAllData);
         Gateway.register(30338,receiveRankData);
         Gateway.register(30339,receivePassData);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readShort();
         var _loc2_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         var _loc3_:String = param1.readUTF();
         var _loc5_:int = param1.readInt();
         HotBloodFightControl.getInstance().m_fightCount = _loc2_;
         HotBloodFightControl.getInstance().m_maxHurts = _loc6_;
         HotBloodFightControl.getInstance().m_hp = _loc3_;
         HotBloodFightControl.getInstance().m_nextRefreshTime = _loc5_;
         HotBloodFightControl.getInstance().updatePanel();
         if(_loc4_)
         {
            TopButtonControl.getInstance().addDynamicBtn(87);
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(87);
         }
      }
      
      private static function receiveRankData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc5_:int = 0;
         HotBloodFightControl.getInstance().m_rankList = [];
         var _loc2_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = param1.readInt();
            _loc6_ = param1.readUTF();
            _loc5_ = param1.readInt();
            HotBloodFightControl.getInstance().m_rankList.push([_loc3_,_loc6_,_loc5_]);
            _loc4_++;
         }
         HotBloodFightControl.getInstance().updateRankPanel();
      }
      
      private static function receivePassData(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         HotBloodFightControl.getInstance().openAlertPanel(_loc3_,_loc2_);
      }
   }
}

