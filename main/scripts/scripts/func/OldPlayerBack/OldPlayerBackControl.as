package func.OldPlayerBack
{
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import control.ui.SocialControl;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import func.OldPlayerBack.data.OldPlayerBackConfigData;
   import func.OldPlayerBack.data.OldPlayerBackData;
   import func.OldPlayerBack.protocal.OldPlayerBackSend;
   import func.OldPlayerBack.ui.OldPlayerBackPanel;
   import func.OldPlayerBack.ui.OldPlayerBackSignInPanel;
   import func.OldPlayerBack.ui.OldPlayerBackXunyuPanel;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class OldPlayerBackControl
   {
      
      public static const isOpen:Boolean = true;
      
      private static var g_instance:OldPlayerBackControl;
      
      private static const OLD_PLAYER_DATE:String = "2021/2/8 00:00:00";
      
      private var m_mainPanel:OldPlayerBackPanel;
      
      private var m_signInPanel:OldPlayerBackSignInPanel;
      
      private var m_xunyuPanel:CommonWindow;
      
      private var m_funcData:OldPlayerBackData;
      
      private var m_isJustClickFriendBtn:Boolean;
      
      private var m_currentRewardSignDay:int;
      
      private var m_isProtocal:Boolean = false;
      
      public function OldPlayerBackControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_mainPanel = new OldPlayerBackPanel();
         m_funcData = new OldPlayerBackData();
         m_xunyuPanel = new OldPlayerBackXunyuPanel();
         m_signInPanel = new OldPlayerBackSignInPanel();
      }
      
      public static function getInstance() : OldPlayerBackControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new OldPlayerBackControl();
         return g_instance;
      }
      
      public function get funcData() : OldPlayerBackData
      {
         return m_funcData;
      }
      
      public function get isJustClickFriendBtn() : Boolean
      {
         return m_isJustClickFriendBtn;
      }
      
      public function checkIsOldPlayer() : Boolean
      {
         return true;
      }
      
      public function openMainPanel() : void
      {
         m_mainPanel.show();
      }
      
      public function requestMainData() : void
      {
         OldPlayerBackSend.request_old_player_back_data();
      }
      
      private function updateTopButton() : void
      {
         if(m_funcData.isOldPlayer && m_funcData.signDayNum < 8)
         {
            TopButtonControl.getInstance().addDynamicBtn(60);
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(60);
         }
      }
      
      public function requestGetReward(param1:int) : void
      {
         OldPlayerBackSend.request_old_player_back_reward(param1);
      }
      
      public function requestSignIn() : void
      {
         m_currentRewardSignDay = m_funcData.signDayNum + 1;
         var _loc1_:Vector.<PropBaseData> = OldPlayerBackControl.getInstance().getCurrentSignReward();
         if(CommonUtils.checkBagEnoughWithPropVec(_loc1_,true))
         {
            OldPlayerBackSend.request_old_player_back_signin();
         }
      }
      
      private function getCurrentSignReward() : Vector.<PropBaseData>
      {
         return OldPlayerBackConfigData.getInstance().getItem(m_currentRewardSignDay).rewardList;
      }
      
      public function receiveGetReward() : void
      {
         m_mainPanel.hide();
      }
      
      public function receiveSignIn() : void
      {
         m_signInPanel.playStarAnimation();
         DelayManage.getInstance().doDelay(1000,showSignInReward);
      }
      
      private function showSignInReward() : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = "签到成功，获得以下物品";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
         _loc3_.yesLabel = "确认";
         var _loc1_:Vector.<PropBaseData> = getCurrentSignReward();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_.pustProp(_loc1_[_loc2_]);
            _loc2_++;
         }
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      public function chooseFriend(param1:PlayerData) : void
      {
         m_isJustClickFriendBtn = false;
         m_mainPanel.chooseRole(param1);
      }
      
      public function openFriendPanel() : void
      {
         m_isJustClickFriendBtn = true;
         SocialControl.getInstance().openOrCloseSocialPanel();
      }
      
      public function receiveMainData(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:Date = DateManage.getInstance().getDateByStr("2021/2/8 00:00:00");
         var _loc6_:Boolean = param1 <= _loc5_.time / 1000;
         m_funcData.isOldPlayer = _loc6_;
         m_funcData.isGetBackReward = param2 == 1;
         m_funcData.signDayNum = param3;
         var _loc7_:Boolean = Boolean(DateManage.getInstance().checkIsSameDay(param4));
         if(_loc7_)
         {
            m_funcData.isSignIn = true;
         }
         else
         {
            m_funcData.isSignIn = false;
         }
         updateTopButton();
         m_mainPanel.readyToUpdateWhenMainData();
         m_signInPanel.readyToUpdateWhenMainData();
         openCurrentPanel();
      }
      
      public function openCurrentPanel() : void
      {
         if(m_isProtocal == false && m_funcData.isOldPlayer == true && m_funcData.isGetBackReward == false)
         {
            m_mainPanel.show();
         }
         if(m_isProtocal == false && m_funcData.isOldPlayer == true && m_funcData.isGetBackReward == true && m_funcData.isSignIn == false && m_funcData.signDayNum < 8)
         {
            m_isProtocal = true;
            m_signInPanel.show();
         }
      }
      
      public function justOpenPanel() : void
      {
         if(m_funcData.isOldPlayer)
         {
            if(m_funcData.isGetBackReward == false)
            {
               m_mainPanel.show();
            }
            else
            {
               m_signInPanel.show();
            }
         }
         else
         {
            PromptControl.getInstance().debugText("你这个新玩家能够点到，这跟想像中不一样啊",1);
         }
      }
      
      public function receiveXunyuRewardStatus(param1:int) : void
      {
         m_funcData.xunyuStatus = param1;
         if(param1 == 1)
         {
            m_xunyuPanel.show();
         }
         m_xunyuPanel.readyToUpdateWhenMainData();
      }
   }
}

