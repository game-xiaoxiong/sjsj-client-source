package func.kingdom.ghostInvasion
{
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.ghostInvasion.ui.GhostInvasionRewardPanel;
   import func.kingdom.ghostInvasion.ui.HireHunterPost;
   import func.kingdom.other.OtherKingdomModule;
   import func.kingdom.runItem.ui.RunItemUI;
   import func.tenguCity.TenguCityModule;
   import func.tenguCity.data.AchievementConfigData;
   import net.protocol.kingdom.KingdomSend;
   import net.protocol.moonWar.MoonWarSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class GhostInvasionControl
   {
      
      private static var g_instance:GhostInvasionControl;
      
      public static const GHOST_CAOPI:int = 1;
      
      public static const GHOST_PANGDE:int = 2;
      
      public static const TIME_UNOPEN:int = 0;
      
      public static const TIME_CAOPI:int = 1;
      
      public static const TIME_PANGDE:int = 2;
      
      public static const STATUS_UNABLE:int = 1;
      
      public static const STATUS_ENABLE:int = 0;
      
      public static const STATUS_REWARDED:int = 2;
      
      private var m_runItemUIDic:Dictionary = new Dictionary();
      
      private var m_data:GhostInvasionData;
      
      private var m_isOpen:Boolean = false;
      
      private var m_enterPassId:int = -1;
      
      public var m_postPaper:HireHunterPost;
      
      private var m_rewardPanel:GhostInvasionRewardPanel;
      
      private var m_rewardingId:int;
      
      public function GhostInvasionControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_data = new GhostInvasionData();
      }
      
      public static function getInstance() : GhostInvasionControl
      {
         if(!g_instance)
         {
            g_instance = new GhostInvasionControl();
         }
         return g_instance;
      }
      
      public function get enterPassId() : int
      {
         return m_enterPassId;
      }
      
      private function set isOpen(param1:Boolean) : void
      {
         if(m_isOpen == param1)
         {
            return;
         }
         if(param1)
         {
            requestInvadeData();
         }
         else
         {
            this.hideRunItem(1);
            this.hideRunItem(2);
            KingdomModule.getInstance().setAllBuildingEnable(true);
         }
         m_isOpen = param1;
      }
      
      public function requestInvadeData() : void
      {
         KingdomSend.requestInvadeData();
      }
      
      public function requestDefeate() : void
      {
         var _loc1_:int = getMorningOrNight();
         if(_loc1_ == -1)
         {
            throw new Error("不在副本时间啊~");
         }
         KingdomSend.requestDefeate(m_data.currentPlayerId,_loc1_);
      }
      
      private function getMorningOrNight() : int
      {
         if(DateManage.getInstance().getCheckedTime().hoursUTC == 13)
         {
            return 1;
         }
         if(DateManage.getInstance().getCheckedTime().hoursUTC == 19)
         {
            return 2;
         }
         return -1;
      }
      
      public function checkNeedHelp(param1:int) : Boolean
      {
         return false;
      }
      
      public function getTimeStatus() : int
      {
         var _loc1_:int = int(DateManage.getInstance().getCheckedTime().hoursUTC);
         var _loc2_:int = int(DateManage.getInstance().getCheckedTime().minutesUTC);
         if(!DateManage.getInstance().isHoliday)
         {
            if(_loc1_ == 19 && _loc2_ >= 0 && _loc2_ < 30)
            {
               return 2;
            }
            return 0;
         }
         if(_loc1_ == 13 && _loc2_ >= 0 && _loc2_ < 30)
         {
            return 1;
         }
         if(_loc1_ == 19 && _loc2_ >= 0 && _loc2_ < 30)
         {
            return 2;
         }
         return 0;
      }
      
      public function startTick() : void
      {
         updateRunItem();
         TimeManage.getInstance().add(1000,updateRunItem);
      }
      
      public function stopTick() : void
      {
         TimeManage.getInstance().remove(updateRunItem);
      }
      
      private function openActivity(param1:Boolean) : void
      {
      }
      
      private function runOrStand(param1:int) : void
      {
         if(!m_data.checkIsDefeated())
         {
            this.runRunItem(param1);
            if(m_data.currentPlayerId == GameData.g_id)
            {
               KingdomModule.getInstance().setAllBuildingEnable(false);
            }
            else
            {
               OtherKingdomModule.getInstance().setAllBuildingFireVisible(true);
            }
         }
         else
         {
            this.standRunItem(param1);
            if(m_data.currentPlayerId == GameData.g_id)
            {
               KingdomModule.getInstance().setAllBuildingEnable(true);
            }
            else
            {
               OtherKingdomModule.getInstance().setAllBuildingFireVisible(false);
            }
         }
      }
      
      public function updateRunItem() : void
      {
      }
      
      protected function onCaopiClick(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         PromptControl.getInstance().debugText("点击曹丕");
         PromptControl.getInstance().debugText("当前玩家" + m_data.currentPlayerId);
         if(m_data.checkIsDefeated())
         {
            _loc3_ = "此战鬼已经被你打败了，快前往其他好友的城池驱逐战鬼吧~";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",3);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            goToPass(1);
         }
      }
      
      protected function onPangdeClick(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         PromptControl.getInstance().debugText("点击庞德");
         PromptControl.getInstance().debugText("当前玩家" + m_data.currentPlayerId);
         if(m_data.checkIsDefeated())
         {
            _loc3_ = "此战鬼已经被你打败了，快前往其他好友的城池驱逐战鬼吧~";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",3);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            goToPass(2);
         }
      }
      
      private function goToPass(param1:int) : void
      {
         var _loc2_:int = int(GameData.me.level);
         switch(param1 - 1)
         {
            case 0:
               if(_loc2_ >= 1 && _loc2_ < 50)
               {
                  m_enterPassId = 195301;
               }
               else if(_loc2_ >= 50 && _loc2_ < 80)
               {
                  m_enterPassId = 195311;
               }
               else if(_loc2_ >= 80 && _loc2_ <= 100)
               {
                  m_enterPassId = 195321;
               }
               RoomControl.getInstance().requestAccessToOnePass(m_enterPassId);
               break;
            case 1:
               if(_loc2_ >= 1 && _loc2_ < 50)
               {
                  m_enterPassId = 195331;
               }
               else if(_loc2_ >= 50 && _loc2_ < 80)
               {
                  m_enterPassId = 195341;
               }
               else if(_loc2_ >= 80 && _loc2_ <= 100)
               {
                  m_enterPassId = 196381;
               }
               RoomControl.getInstance().requestAccessToOnePass(m_enterPassId);
               break;
            default:
               throw new Error("填错ID了");
         }
      }
      
      public function pushRunItem(param1:RunItemUI, param2:int) : void
      {
         if(!m_runItemUIDic[param2])
         {
            m_runItemUIDic[param2] = [];
         }
         (m_runItemUIDic[param2] as Array).push(param1);
         param1.hide();
         switch(param2 - 1)
         {
            case 0:
               param1.addEventListener("click",onCaopiClick);
               break;
            case 1:
               param1.addEventListener("click",onPangdeClick);
         }
      }
      
      public function openPostPaper() : void
      {
         if(!m_postPaper)
         {
            m_postPaper = new HireHunterPost();
         }
         m_postPaper.show();
      }
      
      public function getRunItemArr(param1:int) : Array
      {
         return m_runItemUIDic[param1];
      }
      
      public function hideRunItem(param1:int) : void
      {
         var _loc2_:Array = this.getRunItemArr(param1);
         for each(var _loc3_:RunItemUI in _loc2_)
         {
            _loc3_.hide();
         }
      }
      
      public function standRunItem(param1:int) : void
      {
         var _loc2_:Array = this.getRunItemArr(param1);
         for each(var _loc3_:RunItemUI in _loc2_)
         {
            _loc3_.appearStand();
         }
      }
      
      public function runRunItem(param1:int) : void
      {
         var _loc2_:Array = this.getRunItemArr(param1);
         for each(var _loc3_:RunItemUI in _loc2_)
         {
            _loc3_.appearRun();
         }
      }
      
      public function receiveInvadeData(param1:Vector.<int>) : void
      {
         m_data.defeatList = param1;
         GhostInvasionControl.getInstance().updateRunItem();
         KingdomModule.getInstance().updateFriendPanel();
         OtherKingdomModule.getInstance().updateFriendPanel();
      }
      
      public function receiveLoss(param1:int) : void
      {
         PromptControl.getInstance().debugText("战鬼抢走了你的资源,返回:" + param1);
         var _loc3_:String = "战鬼在你的城池肆虐后逃走了，还带走了10%的石料和肉块！";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"提示",3);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function setPlayer(param1:int) : void
      {
         m_data.currentPlayerId = param1;
      }
      
      public function openRwardPanel() : void
      {
         if(!m_rewardPanel)
         {
            m_rewardPanel = new GhostInvasionRewardPanel();
         }
         m_rewardPanel.show();
      }
      
      public function checkIsDefeated(param1:int) : Boolean
      {
         return m_data.checkIsDefeated(param1);
      }
      
      public function updateAwardPanelByProtocal() : void
      {
         if(m_rewardPanel)
         {
            m_rewardPanel.updateWhenProtocal();
         }
      }
      
      public function requestWarData() : void
      {
         MoonWarSend.requestAchievementData();
      }
      
      public function requestExploitReward(param1:int) : void
      {
         m_rewardingId = param1;
         MoonWarSend.requestExploitReward(param1);
      }
      
      public function getRewardStatus() : int
      {
         if(TenguCityModule.getInstance().tenguAchieveData.yesterdayAchieve == 0)
         {
            return 1;
         }
         if(!DateManage.getInstance().checkPassedTime(TenguCityModule.getInstance().tenguAchieveData.rewardTimeStamp,0))
         {
            return 2;
         }
         if(KingdomDataControl.kingdom_status == 1)
         {
            return 1;
         }
         return 0;
      }
      
      public function exploitRewardSuccess() : void
      {
         var _loc3_:String = "领取成功\n每天都要记得领奖哦";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"提示",3);
         _loc1_.yesLabel = "确定";
         var _loc2_:PropBaseData = AchievementConfigData.getInstance().getInvasionData_TitleId(m_rewardingId - 7).prop;
         _loc1_.pustProp(_loc2_);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
   }
}

