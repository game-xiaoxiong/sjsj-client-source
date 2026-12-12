package control.catchCat
{
   import cfg.Global;
   import utils.DateManage;
   
   public class DataCatchCatControl
   {
      
      private static var g_instance:DataCatchCatControl;
      
      private var m_catInfoList:Array;
      
      private var m_updateDate:int;
      
      private var m_rewardArr:Array;
      
      private var m_monthRewardTime:String;
      
      public function DataCatchCatControl()
      {
         super();
         if(g_instance)
         {
            throw Error("DataCatchCatControl是单例");
         }
         this.init();
      }
      
      public static function getInstance() : DataCatchCatControl
      {
         if(!g_instance)
         {
            g_instance = new DataCatchCatControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         var _loc11_:Object = null;
         var _loc10_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Date = null;
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc8_:Date = null;
         var _loc3_:Object = null;
         _loc3_ = Global.g_ResourcesManager.getResXMLObject("propHide");
         m_catInfoList = [];
         for each(_loc11_ in _loc3_)
         {
            if(!(_loc11_ is String))
            {
               m_catInfoList[int(_loc11_.HideId)] = new CatchCatData(_loc11_);
               if(int(_loc11_.HideId) == 1)
               {
                  _loc10_ = _loc11_.MonthlyReward;
                  m_rewardArr = [];
                  _loc5_ = _loc10_.split(";");
                  _loc6_ = 0;
                  while(_loc6_ < 5)
                  {
                     m_rewardArr.push(new CatchCatMonthRewardData(_loc5_[_loc6_]));
                     _loc6_++;
                  }
                  _loc9_ = int(_loc11_.UpdateDate);
                  _loc1_ = _loc9_ % 10000 / 100;
                  _loc2_ = _loc9_ % 100;
                  _loc4_ = new Date(2013,_loc1_ - 1,_loc2_,23);
                  _loc7_ = _loc4_.time / 1000 - 28800;
                  _loc12_ = DateManage.getInstance().getTime().time / 1000;
                  if(_loc7_ < _loc12_)
                  {
                     _loc7_ += 2419200 * (int((_loc12_ - _loc7_) / 2419200) + 1);
                     _loc8_ = new Date();
                     _loc8_.time = (_loc7_ + 28800) * 1000;
                     _loc1_ = _loc8_.monthUTC + 1;
                     _loc2_ = _loc8_.dateUTC;
                  }
                  m_monthRewardTime = "奖励当天领取；累计奖励在" + _loc1_ + "月" + _loc2_ + "日前领取。";
               }
            }
         }
      }
      
      public function get monthRewardTime() : String
      {
         return m_monthRewardTime;
      }
      
      public function getCatchCatData(param1:int) : CatchCatData
      {
         if(this.m_catInfoList[param1])
         {
            return this.m_catInfoList[param1];
         }
         trace("指定的躲猫猫不存在:",param1);
         return null;
      }
      
      public function getRewardByIndex(param1:int) : CatchCatMonthRewardData
      {
         return this.m_rewardArr[param1];
      }
   }
}

