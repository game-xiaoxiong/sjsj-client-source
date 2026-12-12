package func.signIn.nationday
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class NationDay20140928Data
   {
      
      public static const STAR_NUM:int = 14;
      
      private static const change_cost_list:Array = [0,0,1,2,4,8,12,16,20];
      
      private static const reward_list:Array = [];
      
      private var m_gameStatus:int = -1;
      
      private var m_gameTimes:int;
      
      private var m_changeTimes:int;
      
      private var m_timeStamp:int;
      
      private var m_rewardStatus:int;
      
      private var m_cardInfo:Array;
      
      private var m_starInfo:Array;
      
      private var m_gameDay:int = 1;
      
      private var m_rewardIndex:int;
      
      private var m_rewardIndexBackup:int;
      
      public var animationStatus:int;
      
      public var m_decsArr:Array;
      
      public function NationDay20140928Data()
      {
         super();
         initCFG();
      }
      
      public function get gameStatus() : int
      {
         return m_gameStatus;
      }
      
      public function checkActivityStatus() : int
      {
         if(m_gameDay > 14)
         {
            return 2;
         }
         return 1;
      }
      
      public function get gameTimes() : int
      {
         return m_gameTimes;
      }
      
      public function checkTodayFinished() : Boolean
      {
         return m_gameTimes > 3;
      }
      
      public function get changeCost() : int
      {
         if(m_changeTimes < change_cost_list.length)
         {
            return change_cost_list[m_changeTimes];
         }
         return change_cost_list[change_cost_list.length - 1];
      }
      
      public function get changeTimes() : int
      {
         return m_changeTimes;
      }
      
      public function get timeStamp() : int
      {
         return m_timeStamp;
      }
      
      public function get leftTimeToStart() : int
      {
         var _loc1_:int = DateManage.getInstance().getTime().time / 1000;
         return m_timeStamp - _loc1_;
      }
      
      public function get rewardStatus() : int
      {
         return m_rewardStatus;
      }
      
      public function get cardInfo() : Array
      {
         if(m_cardInfo)
         {
            return m_cardInfo;
         }
         return [];
      }
      
      public function get starInfo() : Array
      {
         if(m_starInfo)
         {
            return m_starInfo;
         }
         return [];
      }
      
      public function get darkStarIndex() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = int(m_gameDay > 14 ? 14 + 1 : m_gameDay);
         _loc1_ = 1;
         while(_loc1_ < _loc2_)
         {
            if(int(m_starInfo[_loc1_]) == 0)
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return 0;
      }
      
      public function get rewardIndex() : int
      {
         return m_rewardIndex;
      }
      
      public function checkEnergyFull() : Boolean
      {
         m_rewardIndexBackup = m_rewardIndex;
         var _loc1_:Array = reward_list[m_rewardIndexBackup];
         if(!_loc1_)
         {
            return false;
         }
         var _loc3_:int = int(_loc1_[1][1]);
         var _loc4_:int = int(GameData.me.nowExp);
         var _loc2_:int = int(GameData.me.maxExp);
         return _loc3_ + _loc4_ > _loc2_;
      }
      
      public function showReward() : void
      {
         var _loc4_:PropBaseData = null;
         var _loc3_:String = "恭喜你获得";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示");
         _loc2_.yesLabel = "太棒了";
         var _loc1_:Array = reward_list[m_rewardIndexBackup];
         for each(var _loc5_:Array in _loc1_)
         {
            _loc4_ = GameData.g_propList.getProp(_loc5_[0]);
            if(_loc4_)
            {
               _loc4_.curHeapNum = _loc5_[1];
               _loc2_.pustProp(_loc4_);
            }
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function receiveInfo(param1:ByteArray) : void
      {
         m_gameDay = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_gameStatus = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_gameTimes = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_changeTimes = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_timeStamp = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_rewardStatus = ByteArrayUtilsForRead.readUnsignedInt(param1);
         m_cardInfo = ByteArrayUtils.readArrayInfo(param1,2,2);
         m_starInfo = ByteArrayUtils.readArrayInfo(param1,2,2);
         this.calculateRewardIndex();
      }
      
      private function calculateRewardIndex() : void
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         for each(var _loc3_:int in m_cardInfo)
         {
            _loc4_ = int(_loc2_[_loc3_]);
            if(_loc4_ == 0)
            {
               _loc1_++;
            }
            _loc2_[_loc3_] = _loc4_ + 1;
         }
         if(_loc1_ == 5)
         {
            m_rewardIndex = 3;
         }
         else if(_loc2_.indexOf(5) >= 0)
         {
            m_rewardIndex = 1;
         }
         else if(_loc2_.indexOf(4) >= 0)
         {
            m_rewardIndex = 2;
         }
         else if(_loc2_.indexOf(3) >= 0)
         {
            if(_loc1_ == 2)
            {
               m_rewardIndex = 4;
            }
            else
            {
               m_rewardIndex = 5;
            }
         }
         else if(_loc2_.indexOf(2) >= 0)
         {
            if(_loc1_ == 3)
            {
               m_rewardIndex = 6;
            }
            else
            {
               m_rewardIndex = 7;
            }
         }
         else
         {
            PromptControl.getInstance().debugText("卡牌结算错误");
            m_rewardIndex = 0;
         }
      }
      
      private function initCFG() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propFlipCard");
         m_decsArr = [];
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = int(_loc3_["Index"]);
               reward_list[_loc1_] = StringUtil.extractStringToArrayInArray(_loc3_["RewardList"]);
               m_decsArr[_loc1_] = [_loc3_["Name"],_loc3_["SuitName"],reward_list[_loc1_]];
            }
         }
      }
   }
}

