package control.data
{
   import cfg.Global;
   import data.CounterXmlData;
   import data.GameData;
   import data.vip.VipLevelXmlData;
   import data.vip.VipOpenXmlData;
   
   public class DataVipControl
   {
      
      private static var g_instance:DataVipControl;
      
      public function DataVipControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : DataVipControl
      {
         if(g_instance == null)
         {
            g_instance = new DataVipControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         initSoulCFG();
      }
      
      private function initSoulCFG() : void
      {
         var _loc1_:XML = null;
         var _loc4_:VipOpenXmlData = null;
         var _loc3_:VipLevelXmlData = null;
         var _loc5_:CounterXmlData = null;
         var _loc6_:XML = Global.g_ResourcesManager.getResXML("propVipOpen");
         var _loc2_:XMLList = _loc6_..item;
         for each(_loc1_ in _loc2_)
         {
            _loc4_ = parseToVipOpen(_loc1_);
            GameData.g_vipOpenKeyBox.put(_loc4_.index,_loc4_);
         }
         _loc6_ = Global.g_ResourcesManager.getResXML("propVipLevel");
         _loc2_ = _loc6_..item;
         for each(_loc1_ in _loc2_)
         {
            _loc3_ = parseToVipLevel(_loc1_);
            GameData.g_vipLvKeyBox.put(_loc3_.lv,_loc3_);
         }
         _loc6_ = Global.g_ResourcesManager.getResXML("propCounter");
         _loc2_ = _loc6_..item;
         for each(_loc1_ in _loc2_)
         {
            _loc5_ = new CounterXmlData();
            _loc5_.cId = int(_loc1_.@ID);
            _loc5_.maxCount = int(_loc1_.@MaxCount);
            GameData.g_counterKeyBox.put(_loc5_.cId,_loc5_);
         }
      }
      
      private function parseToVipOpen(param1:XML) : VipOpenXmlData
      {
         var _loc2_:VipOpenXmlData = new VipOpenXmlData();
         _loc2_.index = int(param1.@Index);
         _loc2_.months = int(param1.@Months);
         _loc2_.days = int(param1.@Days);
         _loc2_.gold = int(param1.@Gold);
         _loc2_.power = int(param1.@Power);
         _loc2_.desc1 = String(param1.@Desc1);
         _loc2_.desc2 = String(param1.@Desc2);
         return _loc2_;
      }
      
      private function parseToVipLevel(param1:XML) : VipLevelXmlData
      {
         var _loc2_:VipLevelXmlData = new VipLevelXmlData();
         _loc2_.lv = int(param1.@VipLv);
         _loc2_.revivalCount = int(param1.@RevivalCount);
         _loc2_.rewardCount = int(param1.@RewardCount);
         _loc2_.power = int(param1.@Power);
         _loc2_.friendMax = int(param1.@FriendMax);
         return _loc2_;
      }
   }
}

