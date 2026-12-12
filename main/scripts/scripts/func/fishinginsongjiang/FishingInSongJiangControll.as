package func.fishinginsongjiang
{
   import cfg.Global;
   import data.GameData;
   import flash.utils.ByteArray;
   import func.fishinginsongjiang.chowhound.ChowHoundPanel;
   import func.fishinginsongjiang.food.FoodTemptationPanel;
   import func.mission.MissionModule;
   import net.BufferFactory;
   import net.SendData;
   
   public class FishingInSongJiangControll
   {
      
      private static var m_instance:FishingInSongJiangControll;
      
      public var m_todayStory:int;
      
      public var m_storyReward:int;
      
      public var m_suipianNum:int;
      
      public var m_yishiNum:int;
      
      public var m_allYishiProgress:int;
      
      public var m_getHuangYueYing:int;
      
      public var m_shiguangReward:int;
      
      private var m_fishingPanel:FishingInSongJiangPanel;
      
      private var m_arrFrame:Array = [1,37,44];
      
      private var m_strTips:Array = ["你的汽水鱼逃走惹","恭喜你，你钓上了一条冰红茶味的鱼。","恭喜你，你钓上了一条芬达味的鱼。","恭喜你，你钓上了一条碧味的鱼。","一炮双响！！恭喜你，你钓上了两条可乐味的鱼。"];
      
      private var m_iFishingNum:int;
      
      private var m_iAllFishingNum:int = 3;
      
      private var m_panelChowHound:ChowHoundPanel;
      
      private var m_panelFoodTemptation:FoodTemptationPanel;
      
      private var m_objInfo:Object;
      
      private var m_arrExchangeTime:Array = [];
      
      private var m_resArr:Array;
      
      private var m_exchangeArr:Array;
      
      private var m_arrExchangeInfo:Array = [];
      
      private var m_timeFactoryPanel:TimeFactoryFortPanel;
      
      public function FishingInSongJiangControll()
      {
         super();
         m_objInfo = Global.g_ResourcesManager.getResXMLObject("propFoodieExch");
      }
      
      public static function get instance() : FishingInSongJiangControll
      {
         if(m_instance == null)
         {
            m_instance = new FishingInSongJiangControll();
         }
         return m_instance;
      }
      
      public function getConch(param1:*, param2:*) : void
      {
         m_todayStory = param1;
         m_storyReward = param2;
      }
      
      public function requestgetConchReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9144);
         SendData.sendGameData(_loc1_);
      }
      
      public function getFrozenGround(param1:*, param2:*, param3:*, param4:*, param5:*) : void
      {
         m_suipianNum = param1;
         m_yishiNum = param2;
         m_allYishiProgress = param3;
         m_getHuangYueYing = param4;
         m_shiguangReward = param5;
      }
      
      public function requestgetProgress() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9148);
         SendData.sendGameData(_loc1_);
      }
      
      public function requestgetYishi(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9146);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public function requestgetYueYing() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9150);
         SendData.sendGameData(_loc1_);
      }
      
      public function sendGetTimeFactoryData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9152);
         SendData.sendGameData(_loc1_);
      }
      
      public function showFishingPanel() : void
      {
         if(m_fishingPanel == null)
         {
            m_fishingPanel = new FishingInSongJiangPanel();
         }
         m_fishingPanel.show();
      }
      
      public function showFishingRet() : void
      {
         if(m_fishingPanel == null)
         {
            return;
         }
         m_fishingPanel.showRet();
      }
      
      public function getFinishingType(param1:int, param2:int) : int
      {
         if(param1 > 39)
         {
            return 4;
         }
         if(param1 > 33)
         {
            return 3;
         }
         if(param1 > 16)
         {
            return 2;
         }
         return 1;
      }
      
      public function getFinishingTyps(param1:int) : String
      {
         if(param1 < m_strTips.length)
         {
            return m_strTips[param1];
         }
         return "";
      }
      
      public function get iFishingNum() : int
      {
         return m_iFishingNum;
      }
      
      public function set iFishingNum(param1:int) : void
      {
         m_iFishingNum = param1;
         if(m_fishingPanel != null)
         {
            m_fishingPanel.initPanel();
         }
      }
      
      public function get iAllFishingNum() : int
      {
         return m_iAllFishingNum;
      }
      
      public function getFishingLeft() : int
      {
         return m_iAllFishingNum - m_iFishingNum;
      }
      
      public function showChowHound() : void
      {
         if(m_panelChowHound == null)
         {
            m_panelChowHound = new ChowHoundPanel();
         }
         m_panelChowHound.show();
      }
      
      public function showFoodTemptation() : void
      {
         if(m_panelFoodTemptation == null)
         {
            m_panelFoodTemptation = new FoodTemptationPanel();
         }
         m_panelFoodTemptation.show();
      }
      
      public function getInfoByIndex(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_objInfo)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.ExchId);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getAllNum() : int
      {
         var _loc2_:int = 0;
         for each(var _loc1_:Object in m_objInfo)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      public function getInfoByKeyAndIndex(param1:String, param2:int) : String
      {
         var _loc4_:* = null;
         var _loc3_:Object = getInfoByIndex(param2);
         if(_loc3_)
         {
            return _loc3_[param1];
         }
         return "";
      }
      
      public function set arrExchangeTime(param1:Array) : void
      {
         m_arrExchangeTime = param1;
      }
      
      public function isCanExchange(param1:int, param2:int) : Boolean
      {
         for each(var _loc3_:Array in m_arrExchangeTime)
         {
            if(_loc3_[0] == param2)
            {
               if(_loc3_[1] < param1)
               {
                  return true;
               }
               return false;
            }
         }
         return true;
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         for each(var _loc2_:Array in m_arrExchangeTime)
         {
            if(_loc2_[0] == param1)
            {
               return _loc2_[1];
            }
         }
         return 0;
      }
      
      public function set arrExchangeInfo(param1:Array) : void
      {
         m_arrExchangeInfo = param1;
      }
      
      public function getResNum(param1:int) : int
      {
         if(!m_arrExchangeInfo)
         {
            return 0;
         }
         if(m_arrExchangeInfo[param1])
         {
            return m_arrExchangeInfo[param1];
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      public function openTimeFactory() : void
      {
         if(!this.m_timeFactoryPanel)
         {
            this.m_timeFactoryPanel = new TimeFactoryFortPanel();
         }
         if(!this.m_timeFactoryPanel.isPopUp)
         {
            this.m_timeFactoryPanel.show();
         }
         this.sendGetTimeFactoryData();
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      public function updateTimeFactoryPanel(param1:Array) : void
      {
         if(this.m_timeFactoryPanel && this.m_timeFactoryPanel.isPopUp)
         {
            this.m_timeFactoryPanel.update(param1);
         }
      }
   }
}

