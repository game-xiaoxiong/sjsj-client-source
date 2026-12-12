package ui.mainUI.tigerTreasureBox.data
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class TigerMachineData
   {
      
      private static var instance:TigerMachineData;
      
      public static const MAX_TIMES:int = 5;
      
      private const XMLName:String = "propChestReward";
      
      private var m_propRewardVec:Dictionary = new Dictionary();
      
      private var m_countSunceWeek:int;
      
      private var m_ifReward:Boolean;
      
      public var m_currentLotteryData:CurrentLotteryData = new CurrentLotteryData();
      
      private var m_leaveTimeStr:String;
      
      private var m_curRound:int;
      
      public var ifNextSunce:Boolean;
      
      private var m_nextRewardTime:Date;
      
      private var m_leaveTime:Number;
      
      private var m_curAvatarIdVec:Vector.<int>;
      
      private var m_avatarIDArr:Array;
      
      public function TigerMachineData()
      {
         var _loc1_:Object = null;
         var _loc2_:Array = null;
         var _loc7_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc4_:int = 0;
         super();
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propChestReward");
         if(!_loc3_)
         {
            throw Error("时间宝箱奖励配置不存在");
         }
         for each(_loc1_ in _loc3_)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc2_ = StringUtil.extractStringToArray(_loc1_["RewardList"],";");
               for each(var _loc6_:String in _loc2_)
               {
                  _loc7_ = StringUtil.extractStringToIntArray(_loc6_);
                  _loc5_ = GameData.g_propList.getProp(_loc7_[0]);
                  if(_loc5_)
                  {
                     _loc5_.curHeapNum = _loc7_[1];
                     _loc4_ = int(_loc1_["id"]);
                     m_propRewardVec[_loc4_] = _loc5_;
                  }
               }
            }
         }
      }
      
      public static function getInstance() : TigerMachineData
      {
         if(!instance)
         {
            instance = new TigerMachineData();
         }
         return instance;
      }
      
      public function get avatarIDArr() : Array
      {
         if(TigerMachineConfigData.getInstance().arr.length == 3)
         {
            m_avatarIDArr = TigerMachineConfigData.getInstance().arr;
         }
         else
         {
            m_avatarIDArr == [10032,10012,10047];
         }
         return m_avatarIDArr;
      }
      
      public function get ifReward() : Boolean
      {
         return m_ifReward;
      }
      
      public function set ifReward(param1:Boolean) : void
      {
         m_ifReward = param1;
      }
      
      public function get curRound() : int
      {
         return m_curRound;
      }
      
      public function get restRound() : int
      {
         return 6 - m_curRound;
      }
      
      public function set curRound(param1:int) : void
      {
         m_curRound = param1;
      }
      
      public function get propRewardVec() : Dictionary
      {
         return m_propRewardVec;
      }
      
      public function set nextRewardTime(param1:Date) : void
      {
         m_nextRewardTime = param1;
      }
      
      public function get countSunceWeek() : int
      {
         return m_countSunceWeek;
      }
      
      public function set countSunceWeek(param1:int) : void
      {
         m_countSunceWeek = param1;
      }
      
      public function get leaveTimeStr() : String
      {
         var _loc1_:String = Math.floor(leaveTime / 1000 / 60).toString();
         var _loc2_:String = Math.floor(leaveTime / 1000 % 60).toString();
         if(_loc1_.length == 1)
         {
            _loc1_ = "0" + _loc1_;
         }
         if(_loc2_.length == 1)
         {
            _loc2_ = "0" + _loc2_;
         }
         return _loc1_ + "分" + _loc2_ + "秒";
      }
      
      public function get leaveTime() : Number
      {
         var _loc1_:Number = m_nextRewardTime.time - DateManage.getInstance().getTime().time;
         if(_loc1_ <= 0)
         {
            m_leaveTime = 0;
         }
         else
         {
            m_leaveTime = _loc1_;
         }
         return m_leaveTime;
      }
   }
}

