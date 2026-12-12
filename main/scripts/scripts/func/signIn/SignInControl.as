package func.signIn
{
   import cfg.Global;
   import control.AchieveRewardControl;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import ui.newGuide.NewGuideControl;
   import utils.DateManage;
   
   public class SignInControl
   {
      
      private static var g_instance:SignInControl;
      
      private const IS_ACTIVITY_OPEN:Boolean = true;
      
      private var m_lastSignTime:int;
      
      private var m_canSign:Boolean;
      
      private var m_hasSign:Boolean;
      
      private var m_rewardList:Array;
      
      private var m_signDays:int;
      
      private var m_rewardInfo:Array;
      
      public var m_activateState:int;
      
      public var isShow:int;
      
      public var isFirst:int;
      
      private var m_isPopUp:Boolean;
      
      public function SignInControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("SignInControl");
         }
         initRewardList();
      }
      
      public static function getInstance() : SignInControl
      {
         if(!g_instance)
         {
            g_instance = new SignInControl();
         }
         return g_instance;
      }
      
      public function checkTodaySigned() : Boolean
      {
         if(m_lastSignTime > DateManage.getInstance().todayFirstTime)
         {
            return true;
         }
         return false;
      }
      
      public function set last_sign_time(param1:int) : void
      {
         m_lastSignTime = param1;
      }
      
      public function showSignUpMsg(param1:int, param2:Array = null) : void
      {
         var _loc3_:IPromptMessage = new PromptMsgSignIn();
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc4_)
         {
            _loc3_.pustProp(_loc4_);
         }
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      public function showSignInMsg(param1:PropBaseData) : void
      {
         if(NewGuideControl.getInstance().isInGuide())
         {
            return;
         }
         var _loc2_:IPromptMessage = new PromptMsgSignIn();
         if(param1)
         {
            _loc2_.pustProp(param1);
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function getReward(param1:int) : void
      {
         m_rewardInfo[param1] = 2;
         AchieveRewardControl.getInstance().openOneInfoPanel(m_rewardList[param1],updatePanel);
      }
      
      private function initRewardList() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:PackRewardConfigDataItem = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propSignReward");
         m_rewardList = [];
         for each(var _loc4_:Object in _loc2_)
         {
            if(!(!_loc4_ || _loc4_ is String))
            {
               _loc3_ = int(_loc4_["SignCount"]);
               _loc1_ = int(_loc4_["RewardId"]);
               _loc5_ = PackRewardConfigData.getInstance().getItem(_loc1_);
               m_rewardList[_loc3_] = _loc5_.rawList;
            }
         }
      }
      
      public function get rewardList() : Array
      {
         if(!m_rewardList)
         {
            initRewardList();
         }
         return m_rewardList;
      }
      
      public function getPropIdByDays(param1:int) : Vector.<PropBaseData>
      {
         if(!m_rewardList)
         {
            initRewardList();
         }
         return m_rewardList[param1];
      }
      
      public function receiveSignInInfo(param1:int, param2:Array, param3:int) : void
      {
         m_signDays = param1;
         m_rewardInfo = param2;
         m_activateState = param3;
         this.updatePanel();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("UPDATE_OLD_PLAYER_SING"));
      }
      
      public function get activate_state() : int
      {
         return m_activateState;
      }
      
      public function get sign_days() : int
      {
         return m_signDays;
      }
      
      public function get all_status() : Array
      {
         if(m_rewardInfo)
         {
            return m_rewardInfo;
         }
         return [];
      }
      
      public function initPanel(param1:MovieClip) : void
      {
         if(!param1)
         {
         }
      }
      
      public function updatePanel() : void
      {
      }
      
      public function set isPopUp(param1:Boolean) : void
      {
         m_isPopUp = param1;
      }
   }
}

