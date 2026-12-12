package func.kingdom.donateRank
{
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.halloween2013.ui.rank.TroubleRankPanel;
   import func.kingdom.KingdomModule;
   import func.kingdom.donateRank.bless.MidAutumnBlessPanel;
   import func.kingdom.other.OtherKingdomModule;
   import func.rewardBubble.RewardBubbleControl;
   import func.unifyTask.UnifyTaskModule;
   import net.protocol.chat.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class KingdomDonateControl
   {
      
      private static var g_instance:KingdomDonateControl;
      
      private var m_panel:TroubleRankPanel;
      
      private var m_donateList:Array;
      
      private var m_myDonateList:Array = [];
      
      private var m_myDonateTimes:int;
      
      private var m_TimeList:Array = [];
      
      private var m_blessPanel:MidAutumnBlessPanel;
      
      private var m_blessAvatar:Vector.<DonateArray>;
      
      private var m_inited:Boolean;
      
      public function KingdomDonateControl()
      {
         super();
      }
      
      public static function getInstance() : KingdomDonateControl
      {
         if(!g_instance)
         {
            g_instance = new KingdomDonateControl();
         }
         return g_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TroubleRankPanel();
         }
         if(!m_panel.isPopUp)
         {
            KingdomModule.getInstance().requestAllData();
            m_panel.show();
         }
      }
      
      public function refreshPanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function receiveDonateList(param1:Array) : void
      {
         m_donateList = param1;
         m_donateList.sort(compare);
         this.refreshPanel();
      }
      
      private function compare(param1:OneDonateData, param2:OneDonateData) : int
      {
         if(param1.times != param2.times)
         {
            return param2.times - param1.times;
         }
         return param2.pid - param1.pid;
      }
      
      public function getDonateListLength() : int
      {
         if(m_donateList)
         {
            return m_donateList.length;
         }
         return 0;
      }
      
      public function getDonateInfoByIndex(param1:int) : OneDonateData
      {
         if(m_donateList)
         {
            return m_donateList[param1];
         }
         return null;
      }
      
      public function receiveMyDonateInfo(param1:int, param2:Array) : void
      {
         m_myDonateTimes = param1;
         m_myDonateList = param2;
      }
      
      public function getMyDonateTimes() : int
      {
         return m_myDonateTimes;
      }
      
      public function donateOnePlayer(param1:int) : void
      {
         m_myDonateList[param1] = 1;
      }
      
      public function checkDonatedByPid(param1:int) : Boolean
      {
         if(m_myDonateList[param1])
         {
            return true;
         }
         return false;
      }
      
      public function receiveCelebrateInfo(param1:int, param2:int, param3:int) : void
      {
         m_TimeList[1] = param1;
         m_TimeList[2] = param2;
         m_TimeList[3] = param3;
         m_TimeList[4] = param3;
      }
      
      public function checkCelebrateReward(param1:int) : int
      {
         var _loc3_:int = int(DateManage.getInstance().getCheckedTime().dateUTC);
         if(_loc3_ < 19 || _loc3_ > 21)
         {
            return 1;
         }
         if(UnifyTaskModule.getInstance().restRecoverCount > 0)
         {
            return 3;
         }
         var _loc2_:int = int(m_TimeList[param1]);
         if(!DateManage.getInstance().checkPassedTime(_loc2_,0))
         {
            return 2;
         }
         return 0;
      }
      
      public function checkToGetReward(param1:int) : void
      {
         switch(checkCelebrateReward(param1))
         {
            case 0:
            case 1:
               break;
            case 2:
               if(param1 == 2)
               {
                  PromptControl.getInstance().autoDestroyText("每人只能领取一份孙尚香的礼物哦~");
                  break;
               }
               PromptControl.getInstance().autoDestroyText("今天你已经领取过了");
         }
      }
      
      public function openTalk(param1:int) : void
      {
         if(!m_blessPanel)
         {
            m_blessPanel = new MidAutumnBlessPanel();
         }
         m_blessPanel.resetPanel(param1);
      }
      
      public function getRewardSuccess(param1:int) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:String = "你获得了：";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc5_,"中秋快乐",3);
         _loc3_.yesLabel = "确认";
         var _loc2_:int = int(DateManage.getInstance().getCheckedTime().dateUTC);
         switch(param1 - 1)
         {
            case 0:
               if(_loc2_ == 19)
               {
                  _loc4_ = GameData.g_propList.getProp(12057);
               }
               else if(_loc2_ == 20)
               {
                  _loc4_ = GameData.g_propList.getProp(12077);
               }
               else
               {
                  _loc4_ = GameData.g_propList.getProp(12031);
               }
               _loc3_.pustProp(_loc4_);
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 1:
               if(_loc2_ == 19)
               {
                  _loc4_ = GameData.g_propList.getProp(22003);
               }
               else if(_loc2_ == 20)
               {
                  _loc4_ = GameData.g_propList.getProp(12047);
                  _loc4_.curHeapNum = 5;
               }
               else
               {
                  _loc4_ = GameData.g_propList.getProp(12037);
               }
               _loc3_.pustProp(_loc4_);
               PromptWindowControl.getInstance().prompt(_loc3_);
               sendTestInfo();
         }
      }
      
      private function getSuperMoonCake() : void
      {
         var _loc2_:Point = null;
         var _loc1_:int = 25;
         while(_loc1_-- > 0)
         {
            _loc2_ = new Point(559 + Math.random() * 100,185 + Math.random() * 80);
            RewardBubbleControl.getInstance().addBubble(30048,8,_loc2_);
         }
      }
      
      private function sendTestInfo() : void
      {
         var _loc2_:PlayerData = OtherKingdomModule.getInstance().getCurShowPlayer();
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:ChatGoods = new ChatGoods();
         _loc1_.putPlayer(1,_loc2_);
         Send.sendTextMsgItems(9,3802,_loc1_);
      }
      
      public function pushAvatar(param1:int, param2:MovieClip) : void
      {
         if(!m_blessAvatar)
         {
            m_blessAvatar = new Vector.<DonateArray>(5);
         }
         if(!m_blessAvatar[param1])
         {
            m_blessAvatar[param1] = new DonateArray();
            m_blessAvatar[param1].defaultVisible = true;
            if(param1 == 3)
            {
               m_blessAvatar[param1].visible = true;
            }
            else
            {
               m_blessAvatar[param1].visible = false;
            }
         }
         param2["index"] = param1;
         param2.addEventListener("click",onClickAvatar);
         m_blessAvatar[param1].push(new LiubeiMovingItem(param2));
         if(!m_inited)
         {
            m_inited = true;
            updateHandler();
         }
      }
      
      public function changeAvatarVisible(param1:int, param2:Boolean) : void
      {
         if(!m_blessAvatar || !m_blessAvatar[param1])
         {
            return;
         }
         m_blessAvatar[param1].defaultVisible = param2;
      }
      
      private function onClickAvatar(param1:MouseEvent) : void
      {
         switch(int(param1.target["index"]) - 1)
         {
            case 0:
               openTalk(1);
               break;
            case 1:
               openTalk(2);
               break;
            case 2:
               openTalk(3 + int(Math.random() * 2));
               break;
            case 3:
               openTalk(2);
         }
      }
      
      private function setAvatarVisible(param1:int, param2:Boolean) : void
      {
         if(!m_blessAvatar[param1])
         {
            return;
         }
         var _loc3_:Boolean = param2 && m_blessAvatar[param1].defaultVisible;
         if(m_blessAvatar[param1].visible == _loc3_)
         {
            return;
         }
         m_blessAvatar[param1].visible = _loc3_;
      }
      
      private function updateHandler() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Date = DateManage.getInstance().getCheckedTime();
         var _loc2_:int = _loc1_.hoursUTC;
         var _loc3_:int = _loc1_.minutesUTC;
         if(_loc2_ == 13)
         {
            setAvatarVisible(2,false);
            setAvatarVisible(4,false);
            if(_loc3_ > 25 && _loc3_ < 41)
            {
               if(_loc3_ > 29 && _loc3_ < 40)
               {
                  if(checkCelebrateReward(1) == 0)
                  {
                     setAvatarVisible(1,true);
                  }
                  else
                  {
                     setAvatarVisible(1,false);
                  }
               }
               else
               {
                  setAvatarVisible(1,false);
               }
               DelayManage.getInstance().doDelay(1000,updateHandler);
            }
            else
            {
               DelayManage.getInstance().doDelay(1000,updateHandler);
               setAvatarVisible(1,false);
            }
         }
         else if(_loc2_ == 19)
         {
            setAvatarVisible(1,false);
            if(_loc3_ > 25 && _loc3_ < 41)
            {
               if(_loc3_ > 29 && _loc3_ < 40)
               {
                  _loc4_ = checkCelebrateReward(2);
                  if(_loc4_ == 0 || _loc4_ == 2)
                  {
                     setAvatarVisible(2,true);
                     setAvatarVisible(4,true);
                  }
                  else
                  {
                     setAvatarVisible(2,false);
                     setAvatarVisible(4,false);
                  }
               }
               else
               {
                  setAvatarVisible(2,false);
                  setAvatarVisible(4,false);
               }
               DelayManage.getInstance().doDelay(1000,updateHandler);
            }
            else
            {
               DelayManage.getInstance().doDelay(1000,updateHandler);
               setAvatarVisible(2,false);
               setAvatarVisible(4,false);
            }
         }
         else
         {
            setAvatarVisible(1,false);
            setAvatarVisible(2,false);
            setAvatarVisible(4,false);
            DelayManage.getInstance().doDelay(1000,updateHandler);
         }
      }
   }
}

