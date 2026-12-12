package func.hell.hellDoor
{
   import cfg.Global;
   import control.conquer.ConquerControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import func.chengong.ChenGongController;
   import func.delayMsg.DelayMsgControl;
   import func.hell.hellDoor.data.HellDoorConfigData;
   import func.hell.hellDoor.data.HellDoorConfigDataItem;
   import func.hell.hellDoor.data.HellDoorData;
   import func.hell.hellDoor.protocal.HellDoorSend;
   import func.hell.hellDoor.ui.HellDoorBloodPanel;
   import func.hell.hellDoor.ui.HellDoorNormalPanel;
   import func.hell.hellDoor.ui.HellDoorShakeMc;
   import func.hell.hellDoor.ui.HellDoorSwordPanel;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import utils.CommonUtils;
   
   public class HellDoorControl
   {
      
      private static var g_instance:HellDoorControl;
      
      public static const MAX_PROGRESS:int = 211;
      
      public static const SHILIAN_PASS:int = 197501;
      
      private var m_normalPanel:HellDoorNormalPanel;
      
      private var m_bloodPanel:HellDoorBloodPanel;
      
      private var m_swordPanel:HellDoorSwordPanel;
      
      private var m_shakemc:HellDoorShakeMc;
      
      private var m_funcData:HellDoorData;
      
      private var m_curMaxLevel:int = 0;
      
      private var m_needPlayStory:Boolean = false;
      
      private var m_needOpenNow:Boolean = false;
      
      private var m_curGhostNum:int;
      
      private var m_lastProgress:int;
      
      private var m_isJustSuccess:Array = [];
      
      public function HellDoorControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         Global.g_LocalEvents.addEventListener("MAX_SOUL_LEVEL_CHANGE",updateMaxLevel);
         m_shakemc = new HellDoorShakeMc();
      }
      
      public static function getInstance() : HellDoorControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new HellDoorControl();
         return g_instance;
      }
      
      public function set needOpenNow(param1:Boolean) : void
      {
         m_needOpenNow = param1;
      }
      
      public function set needPlayStory(param1:Boolean) : void
      {
         m_needPlayStory = param1;
      }
      
      public function get needOpenNow() : Boolean
      {
         return m_needOpenNow;
      }
      
      public function get needPlayStory() : Boolean
      {
         return false;
      }
      
      private function updateMaxLevel(param1:LocalEvent) : void
      {
         if(m_curMaxLevel > 0 && m_curMaxLevel < 30 && GameData.me.maxSoulLevel >= 30)
         {
            m_needPlayStory = true;
         }
         else if(GameData.me.maxSoulLevel >= 30)
         {
            m_needOpenNow = true;
         }
         m_curMaxLevel = GameData.me.maxSoulLevel;
      }
      
      public function get funcData() : HellDoorData
      {
         return m_funcData;
      }
      
      public function openUnTakePanel(param1:NewStoryEvent = null) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_OVER",openUnTakePanel);
         requestTakeTask();
         m_normalPanel.show();
      }
      
      public function openFuncPanel() : void
      {
         m_bloodPanel.show();
      }
      
      public function openShakeMc() : void
      {
         m_shakemc.show();
      }
      
      public function stopShakeMc() : void
      {
         m_shakemc.stopShake();
      }
      
      public function updateKingdomStuff() : void
      {
      }
      
      public function requestMainData() : void
      {
         HellDoorSend.request_helldoor_data();
      }
      
      public function requestTakeTask() : void
      {
         HellDoorSend.request_helldoor_task_take();
      }
      
      public function requestTakeReward(param1:int) : void
      {
         HellDoorSend.request_helldoor_task_reward(param1);
      }
      
      public function requestConsumeGhost(param1:int = -1, param2:Boolean = false) : void
      {
         if(param1 == -1)
         {
            param1 = m_funcData.swordGhostNum;
         }
         m_curGhostNum = param1;
         m_lastProgress = m_funcData.swordStep;
         if(param2)
         {
            PromptControl.getInstance().autoDestroyText("完美敲打");
         }
         HellDoorSend.request_helldoor_restore(param1,param2);
      }
      
      public function receive_takeTask(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("接任务成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("当前任务未完成并领取奖励");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有后续任务了");
         }
      }
      
      public function receive_takeReward(param1:int, param2:int = 1) : void
      {
         var _loc3_:HellDoorConfigDataItem = null;
         switch(param1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取奖励成功");
               _loc3_ = HellDoorConfigData.getInstance().getItem(param2);
               Global.g_LocalEvents.addEventListener("STORY_OVER",onOverStory);
               NewStoryModule.getInstance().startStory(_loc3_.endStoryId);
               if(param2 == 5)
               {
                  HellDoorControl.getInstance().openShakeMc();
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("不是当前任务");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("不是已完成未领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满,整理背包后，点击周泰领取");
         }
      }
      
      public function onOverStory(param1:NewStoryEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onOverStory);
         stopShakeMc();
      }
      
      public function receive_consumeGhost(param1:int) : void
      {
         var _loc2_:int = 0;
         switch(param1)
         {
            case 0:
               _loc2_ = (m_funcData.swordStep - m_lastProgress) / 211;
               if(m_funcData.swordStep >= 211)
               {
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("当前任务不是修复剑柄");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你没有那么多资源供你消耗");
         }
      }
      
      public function checkCurTaskStatus(param1:int = -1) : int
      {
         if(param1 == 0)
         {
            return 3;
         }
         if(param1 == -1)
         {
            param1 = m_funcData.curHellDoorTaskId;
         }
         if(m_funcData.mission_line[param1] == null)
         {
            return 0;
         }
         return m_funcData.mission_line[param1];
      }
      
      private function openDialog_chengong() : void
      {
         var _loc2_:String = "冥界之气萦绕在桃源村上空\n协助陈宫劈开乌云，驱除冥气";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"周泰：",4);
         _loc1_.yesLabel = "现在就去";
         _loc1_.yesCallBack = ChenGongController.instance.onOpenPanel;
         _loc1_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function clickKingdomStuff() : void
      {
         if(ChenGongController.instance.iIsGetEndReward != 1)
         {
            openDialog_chengong();
            return;
         }
         switch(checkCurTaskStatus())
         {
            case 0:
               Global.g_LocalEvents.addEventListener("STORY_OVER",openUnTakePanel);
               NewStoryModule.getInstance().startStory(m_funcData.curConfigDataItem.startStoryId);
               break;
            case 1:
               openTakenPanel();
               break;
            case 2:
               openRewardPanel();
               break;
            case 3:
               openDialog_wait();
         }
      }
      
      private function openDialog_wait() : void
      {
         var _loc2_:String = "冥界之门即将开启\n我们能做的就只有静静地等候...";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"冥界之门开启倒计时",3);
         _loc1_.yesLabel = "确认";
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function openTakenPanel() : void
      {
         if(m_funcData.curHellDoorTaskId == 4)
         {
            m_bloodPanel.show();
            return;
         }
         if(m_funcData.curHellDoorTaskId == 3)
         {
            m_swordPanel.show();
            return;
         }
         m_normalPanel.show();
      }
      
      private function openRewardPanel() : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = m_funcData.curConfigDataItem.missionName + "任务完成\n周泰送你以下奖励";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"撒花",3);
         _loc3_.yesLabel = "领取奖励";
         var _loc1_:Vector.<PropBaseData> = m_funcData.curConfigDataItem.rewardItem.rawList;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_.pustProp(_loc1_[_loc2_]);
            _loc2_++;
         }
         _loc3_.tipContent = "请确保背包有空余的位置";
         _loc3_.yesCallBack = clickToGetReward;
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function clickToGetReward() : void
      {
         var _loc1_:Vector.<PropBaseData> = m_funcData.curConfigDataItem.rewardItem.rawList;
         if(CommonUtils.checkBagEnoughWithPropVec(_loc1_))
         {
            requestTakeReward(m_funcData.curHellDoorTaskId);
         }
      }
      
      public function openSwordPanel() : void
      {
         m_swordPanel.show();
      }
      
      public function openMonsterPanel() : void
      {
         ConquerControl.getInstance().openPanel(false,true,3);
      }
      
      public function receive_MainData(param1:int, param2:int, param3:Dictionary, param4:int, param5:Array, param6:Array) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         m_isJustSuccess = [true,true,true,true,true];
         m_funcData.swordStep = param1;
         m_funcData.swordGhostNum = param2;
         _loc7_ = 0;
         while(_loc7_ < m_isJustSuccess.length)
         {
            m_isJustSuccess[_loc7_] &&= checkCurTaskStatus(_loc7_ + 1) == 1;
            _loc7_++;
         }
         m_funcData.mission_line = param3;
         _loc8_ = 0;
         while(_loc8_ < m_isJustSuccess.length)
         {
            m_isJustSuccess[_loc8_] &&= checkCurTaskStatus(_loc8_ + 1) == 2;
            _loc8_++;
         }
         m_funcData.curHellDoorTaskId = param4;
         m_funcData.mon_ed = param5;
         m_funcData.pass_ed = param6;
         _loc9_ = 0;
         while(_loc9_ < m_isJustSuccess.length)
         {
            if(m_isJustSuccess[_loc9_] == true)
            {
               m_swordPanel.hide();
               m_bloodPanel.hide();
               m_normalPanel.hide();
               DelayMsgControl.getInstance().pushOutSceneDelayCallBack(openRewardPanel);
               break;
            }
            _loc9_++;
         }
         AdventureMapContorl.getInstance().updateHellDoor(true);
         m_normalPanel.readyToUpdateWhenMainData();
         m_bloodPanel.readyToUpdateWhenMainData();
         m_swordPanel.readyToUpdateWhenMainData();
      }
      
      private function closeAndOpenReward() : void
      {
         openRewardPanel();
      }
   }
}

