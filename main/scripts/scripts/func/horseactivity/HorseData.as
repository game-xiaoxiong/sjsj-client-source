package func.horseactivity
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.DateManage;
   
   public class HorseData implements ITween
   {
      
      private static var m_instance:HorseData;
      
      private var m_xmlAlpaca:Object;
      
      public var m_arrLearnSkillStarNum:Array = [200,400,800,1600,3200,6400];
      
      private var m_arrSkillIds:Array = [10960201,20860501,20860201,20860301,20860401,20860101];
      
      private var m_arrBattleId:Array = [206201,206301,206401,206501];
      
      private var m_iCurSeletedBattleIndex:int = 0;
      
      private var m_strStartTime:String = "13:30";
      
      private var m_strEndTime:String = "14:00";
      
      private var m_iTotalTime:Number = 5000;
      
      private var m_iStarNum:int;
      
      private var m_cd:int;
      
      private var m_arrBattle:Array = [];
      
      private var m_arrBattleReward:Array = [];
      
      public function HorseData()
      {
         super();
         m_xmlAlpaca = Global.g_ResourcesManager.getResXMLObject("propAlpacaReward");
         TweenControl.getInstance().addTween(this);
      }
      
      public static function getInstance() : HorseData
      {
         if(m_instance == null)
         {
            m_instance = new HorseData();
         }
         return m_instance;
      }
      
      public function getSkillIdByIndex(param1:int) : int
      {
         if(param1 < m_arrSkillIds.length)
         {
            return int(m_arrSkillIds[param1]);
         }
         return 0;
      }
      
      public function getStarNumByIndex(param1:int) : int
      {
         var _loc3_:int = getSkillIdByIndex(param1);
         var _loc2_:SkillData = GameData.g_skillAll.getSkill(_loc3_);
         var _loc4_:Array = _loc2_.learnItem.needExp;
         if(_loc4_ && _loc4_.length >= 2)
         {
            return int(_loc4_[1]);
         }
         return 0;
      }
      
      public function getalPACAXMLByBattleID(param1:int) : Object
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc5_:Date = null;
         for each(var _loc3_:Object in m_xmlAlpaca)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_.PassId);
               if(_loc4_ == param1)
               {
                  _loc2_ = String(_loc3_.Ymd);
                  _loc5_ = DateManage.getInstance().getDateByStr(_loc2_);
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function isInbattle(param1:int) : Boolean
      {
         var _loc2_:int = m_arrBattleId.indexOf(param1);
         if(_loc2_ == -1)
         {
            return false;
         }
         return true;
      }
      
      public function getBattleIdByIndex(param1:int) : int
      {
         return m_arrBattleId[param1];
      }
      
      public function getKeyByBattleIndex(param1:int, param2:String) : String
      {
         var _loc5_:int = getBattleIdByIndex(param1);
         var _loc3_:Object = getalPACAXMLByBattleID(_loc5_);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().debugText("今天的数据有问题啊");
            return "";
         }
         return String(_loc3_[param2]);
      }
      
      public function get iCurSeletedBattleIndex() : int
      {
         return m_iCurSeletedBattleIndex;
      }
      
      public function set iCurSeletedBattleIndex(param1:int) : void
      {
         if(m_iCurSeletedBattleIndex == param1)
         {
            return;
         }
         m_iCurSeletedBattleIndex = param1;
         HorseController.getInstance().updateBattle();
      }
      
      public function updateRewardList(param1:int, param2:Vector.<F_absGrid>) : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc7_:PropBaseData = null;
         var _loc6_:int = int(param2.length);
         var _loc8_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            _loc3_ = HorseData.getInstance().getKeyByBattleIndex(param1,"RewardList");
            _loc4_ = _loc3_.split(/;/);
            _loc8_ = String(_loc4_[_loc5_]).split(",");
            _loc7_ = GameData.g_propList.getProp(int(_loc8_[0]));
            _loc7_.curHeapNum = int(_loc8_[1]);
            param2[_loc5_].addOrUpdateIcon(_loc7_);
            _loc5_++;
         }
      }
      
      public function getCurBattleId() : int
      {
         return int(getKeyByBattleIndex(m_iCurSeletedBattleIndex,"PassId"));
      }
      
      public function get strStartTime() : String
      {
         return m_strStartTime;
      }
      
      public function get strEndTime() : String
      {
         return m_strEndTime;
      }
      
      public function get cdTime() : int
      {
         return m_cd - DateManage.getInstance().getTime().time / 1000;
      }
      
      public function isInActivityTime() : int
      {
         var _loc1_:Date = DateManage.getInstance().getTime();
         var _loc2_:String = _loc1_.fullYear + "/" + (_loc1_.month + 1) + "/" + _loc1_.date + " " + m_strStartTime;
         var _loc3_:String = _loc1_.fullYear + "/" + (_loc1_.month + 1) + "/" + _loc1_.date + " " + m_strEndTime;
         var _loc4_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc2_));
         if(!_loc4_)
         {
            return 1;
         }
         var _loc5_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc3_));
         if(_loc5_)
         {
            return 3;
         }
         return 2;
      }
      
      public function isDTStartTime() : String
      {
         var _loc5_:Date = DateManage.getInstance().getTime();
         var _loc3_:String = _loc5_.fullYear + "/" + (_loc5_.month + 1) + "/" + _loc5_.date + " " + m_strStartTime;
         var _loc2_:Date = DateManage.getInstance().getDateByStr(_loc3_);
         var _loc1_:Number = -DateManage.getInstance().getPassedMinSecByTime(_loc2_.getTime());
         return DateManage.getInstance().getChangeTimeFormat(int(_loc1_ / 1000));
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_iTotalTime += param1;
         if(m_iTotalTime < 1000)
         {
            return;
         }
         m_iTotalTime = 0;
         HorseController.getInstance().refreshTime();
         HorseController.getInstance().updateEnter();
      }
      
      public function destroy() : void
      {
      }
      
      public function get iStarNum() : int
      {
         return m_iStarNum;
      }
      
      public function get cd() : int
      {
         return m_cd;
      }
      
      public function setHorseData(param1:int, param2:Array, param3:Array, param4:int) : void
      {
         m_iStarNum = param1;
         m_arrBattle = param2;
         m_arrBattleReward = param3;
         m_cd = param4;
         HorseController.getInstance().updateData();
      }
      
      public function getBattleRewardState(param1:int) : int
      {
         for each(var _loc2_:Array in m_arrBattle)
         {
            if(_loc2_[0] == param1)
            {
               return _loc2_[1];
            }
         }
         return 0;
      }
      
      public function getBattleRewardBtnState(param1:int) : int
      {
         for each(var _loc2_:Array in m_arrBattleReward)
         {
            if(_loc2_[0] == param1)
            {
               return _loc2_[1];
            }
         }
         return 0;
      }
      
      public function isHasReward() : Boolean
      {
         for each(var _loc1_:Array in m_arrBattleReward)
         {
            if(_loc1_[1] == 2)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getIndexByBattleId(param1:int) : int
      {
         return m_arrBattleId.indexOf(param1);
      }
   }
}

