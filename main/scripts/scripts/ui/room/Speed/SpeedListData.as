package ui.room.Speed
{
   import control.room.RoomControl;
   import data.topsspeed.TopsSpeedData;
   import flash.utils.Dictionary;
   import func.specialReward.SpecialRewardControl;
   
   public class SpeedListData
   {
      
      private static var m_instance:SpeedListData;
      
      public var myBestTime:int;
      
      public var preBestTime:int;
      
      public var canGetReward:Boolean;
      
      public var rewardType:int;
      
      private var m_dicTopsSpeed:Dictionary = new Dictionary();
      
      public function SpeedListData()
      {
         super();
      }
      
      public static function getInstance() : SpeedListData
      {
         if(m_instance == null)
         {
            m_instance = new SpeedListData();
         }
         return m_instance;
      }
      
      public function setMyInfo(param1:int, param2:int, param3:int, param4:int) : void
      {
         myBestTime = param1;
         preBestTime = param2;
         canGetReward = param3 == 1;
         rewardType = param4;
         RoomControl.getInstance().refreshSpeedCompeteRoom();
         if(canGetReward && rewardType >= 1 && rewardType <= 10)
         {
            SpecialRewardControl.getInstance().updateCount(2,1);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(2,0);
         }
      }
      
      public function setMyTopsSpeedInfo(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:Array = null;
         if(m_dicTopsSpeed.hasOwnProperty(param1))
         {
            _loc6_ = m_dicTopsSpeed[param1];
         }
         else
         {
            _loc6_ = [];
         }
         _loc6_[0] = param2;
         _loc6_[1] = param3;
         _loc6_[2] = param4 == 1;
         _loc6_[3] = param5;
         m_dicTopsSpeed[param1] = _loc6_;
         RoomControl.getInstance().refreshSpeedCompeteRoom();
         TopsSpeedData.instance.setTimeByPassId(param1,param2);
      }
      
      public function getTopsSpeedByPassId(param1:int) : Array
      {
         if(m_dicTopsSpeed.hasOwnProperty(param1))
         {
            return m_dicTopsSpeed[param1];
         }
         return [];
      }
   }
}

