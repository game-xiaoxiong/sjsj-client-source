package func.pumpkinCity
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import cookie.CacheData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.propData.PropBaseData;
   import func.fashionRoom.FashionDataControl;
   import func.fashionRoom.FashionRoomControl;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomData;
   import func.pumpkinCity.data.PumpkinCityData;
   import func.pumpkinCity.data.TimePointConfigData;
   import func.pumpkinCity.data.TimePointConfigDataItem;
   import func.pumpkinCity.ui.PumpkinCityView;
   import func.pumpkinCity.ui.PumpkinExchangePanel;
   import func.pumpkinCity.ui.flower.FlowerPanel;
   import func.pumpkinCity.ui.post.PumpkinPost;
   import func.pumpkinCity.ui.title.GhostTitleIntroduction;
   import func.pumpkinCity.ui.vote.VotePanel;
   import net.protocol.halloween2013.HalloweenSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class PumpkinCityModule
   {
      
      public static var isOpen:Boolean;
      
      private static var g_instance:PumpkinCityModule;
      
      private var m_funcData:PumpkinCityData;
      
      private var m_panel:PumpkinCityView;
      
      private var m_votePanel:VotePanel;
      
      private var m_flowerPanel:FlowerPanel;
      
      private var m_pumpkinPost:PumpkinPost;
      
      private var m_exchangePanel:PumpkinExchangePanel;
      
      private var m_titleIntroduction:GhostTitleIntroduction;
      
      private var m_curVoteId:int;
      
      public function PumpkinCityModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initParam();
      }
      
      public static function getInstance() : PumpkinCityModule
      {
         if(!g_instance)
         {
            g_instance = new PumpkinCityModule();
         }
         return g_instance;
      }
      
      private function initParam() : void
      {
         m_panel = new PumpkinCityView();
         m_votePanel = new VotePanel();
         m_flowerPanel = new FlowerPanel();
         m_funcData = new PumpkinCityData();
      }
      
      public function openCityPanel() : void
      {
         var onNewStory:* = function():void
         {
            m_panel.show();
            m_panel.updateGhostBar(countCurNum());
            if(checkShow(160771))
            {
               NewStoryModule.getInstance().startStory(160771,onNewStory);
               CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",160771);
            }
         };
         if(m_panel)
         {
            isOpen = true;
            if(checkShow(160711))
            {
               NewStoryModule.getInstance().startStory(160711,onNewStory);
               CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",160711);
            }
            else
            {
               m_panel.show();
               m_panel.updateGhostBar(countCurNum());
            }
         }
         else
         {
            PromptControl.getInstance().debugText("面板未初始化");
         }
      }
      
      public function checkShow(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Array = CacheData.getInstance().getCacheNewStory("NEWSTORYARRAY");
         if(_loc3_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_] == param1)
               {
                  return false;
               }
               _loc2_++;
            }
         }
         return true;
      }
      
      public function update() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function getFuncData() : PumpkinCityData
      {
         return m_funcData;
      }
      
      public function openVotePanel() : void
      {
         if(m_votePanel)
         {
            m_votePanel.show();
         }
      }
      
      public function openExchangePanel() : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new PumpkinExchangePanel();
         }
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
      }
      
      public function closeExchangePanel() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.hide();
         }
      }
      
      public function countCurNum() : int
      {
         var _loc7_:int = 0;
         var _loc6_:int = DateManage.getInstance().getCheckedTime().secondsUTC + DateManage.getInstance().getCheckedTime().minutesUTC * 60;
         var _loc3_:Date = DateManage.getInstance().getDateByStr("2013/11/8 00:00:00");
         var _loc4_:Number = _loc3_.time;
         var _loc1_:Number = Number(DateManage.getInstance().getTime().time);
         var _loc5_:int = Math.ceil((_loc1_ - _loc4_) / 1000 / 3600);
         if(_loc5_ <= 1)
         {
            _loc5_ = 2;
         }
         if(_loc5_ > TimePointConfigData.getInstance().getDicLength())
         {
            PromptControl.getInstance().debugText("内网服务器时间漂移，请等待~");
            return 0;
         }
         var _loc8_:TimePointConfigDataItem = TimePointConfigData.getInstance().getDataItem(_loc5_);
         var _loc2_:TimePointConfigDataItem = TimePointConfigData.getInstance().getDataItem(_loc5_ - 1);
         return int(_loc2_.num + (_loc8_.num - _loc2_.num) * _loc6_ / 3600);
      }
      
      public function updateExchangePanel() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.updatePanel();
         }
      }
      
      public function get coinNum() : int
      {
         return m_funcData.ghostCoinNum;
      }
      
      public function get exchangeStatusArray() : Array
      {
         if(m_funcData.exchangeInfo)
         {
            return m_funcData.exchangeInfo;
         }
         return [];
      }
      
      public function requestExchangeReward(param1:int) : void
      {
         HalloweenSend.requestExchangeHandler(param1);
      }
      
      public function openToPass() : void
      {
         var _loc1_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(!FashionDataControl.getInstance().checkGhostOrNightSuit())
         {
            _loc1_ = "没穿“夜”“鬼”时装可是会被战鬼识破的。鬼系列时装商城有售哦~";
            _loc2_ = new PromptMsgCanCallBack(_loc1_,"系统提示",3);
            _loc2_.yesLabel = "去装扮屋";
            _loc2_.yesCallBack = FashionRoomControl.getInstance().openPanel;
            _loc2_.tipContent = "“鬼”系列时装商城有售哦~";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         if(AdventureModel.getInstance().forceSetTargetByPassId(206001))
         {
            AdventureMapContorl.ADVENTURE_MAP_TYPE = 1;
            RoomControl.getInstance().openHallPanel(1);
         }
      }
      
      public function openTitleIntroduction() : void
      {
         if(!m_titleIntroduction)
         {
            m_titleIntroduction = new GhostTitleIntroduction();
         }
         if(!m_titleIntroduction.isPopUp)
         {
            m_titleIntroduction.show();
         }
      }
      
      public function requestVoteSomeone(param1:int) : void
      {
         var _loc2_:int = 0;
         m_curVoteId = param1;
         _loc2_ = m_curVoteId;
         HalloweenSend.requestVoteHandler(_loc2_);
      }
      
      public function requestPumpkinCityData() : void
      {
         HalloweenSend.requestPumpkinData();
      }
      
      public function receivePumpkinCityData(param1:int, param2:int, param3:int, param4:int, param5:Array, param6:int, param7:Array, param8:Array) : void
      {
         m_funcData.exchangeInfo = param5;
         m_funcData.exploitNum = param2;
         m_funcData.ghostCoinNum = param3;
         m_funcData.passTimes = param4;
         m_funcData.todayVoteTimes = param1;
         m_funcData.rewarded = param6;
         m_funcData.flowerInfo = param7;
         m_funcData.flowerRewardInfo = param8;
         var _loc9_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         KingdomModule.getInstance().updateChildFunc(_loc9_);
         KingdomModule.getInstance().openStory();
         this.updateExchangePanel();
         m_panel.readyToUpdateWhenMainData();
         m_votePanel.readyToUpdateWhenMainData();
         m_flowerPanel.readyToUpdateWhenMainData();
      }
      
      public function requestPresentFlower() : void
      {
      }
      
      public function testAddExploit() : void
      {
         m_funcData.exploitNum += 5000;
      }
      
      public function voteSuccess(param1:int) : void
      {
         var _loc3_:String = null;
         switch(m_curVoteId - 1)
         {
            case 0:
               _loc3_ = "花鬘";
               break;
            case 1:
               _loc3_ = "庞德";
               break;
            case 2:
               _loc3_ = "关凤";
               break;
            case 3:
               _loc3_ = "夏侯惇";
         }
         var _loc2_:Boolean = param1 == 1;
         afterFlowerSuccess(_loc2_,m_curVoteId);
      }
      
      private function afterFlowerSuccess(param1:Boolean, param2:int) : void
      {
         m_flowerPanel.updateAfterSuccess(param1,param2);
      }
      
      private function CritSuccess() : void
      {
         m_votePanel.updateAfterCritVote();
      }
      
      private function NormalSuccess() : void
      {
         m_votePanel.updateAfterNormalVote(m_curVoteId);
      }
      
      public function checkVoteEnable() : Boolean
      {
         return m_funcData.leaveVoteTime > 0;
      }
      
      public function openPumpkinPostPaper() : void
      {
         if(m_pumpkinPost == null)
         {
            m_pumpkinPost = new PumpkinPost();
         }
         m_pumpkinPost.show();
      }
      
      public function openRewardPanel() : void
      {
         var _loc3_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         var _loc2_:PropBaseData = null;
         if(!checkRewarded())
         {
            if(FashionDataControl.getInstance().checkGhostOrNightSuit())
            {
               _loc3_ = "你拥有【夜鬼系列】时装，可以以战鬼的身份进入黑暗南瓜城。大乔送你以下奖励";
               _loc2_ = GameData.g_propList.getProp(12030);
               _loc2_.curHeapNum = 2;
               _loc1_ = new PromptMsgCanCallBack(_loc3_,"提示",3,rewardB);
               _loc1_.pustProp(_loc2_);
               _loc1_.yesLabel = "领取";
               _loc1_.noCallBack = rewardB;
               PromptWindowControl.getInstance().prompt(_loc1_);
            }
            else
            {
               _loc3_ = "大乔送你一件【鬼】时装，穿戴可以战鬼身份进入黑暗南瓜城。";
               _loc2_ = GameData.g_propList.getProp(300454);
               _loc2_.curHeapNum = 1;
               _loc1_ = new PromptMsgCanCallBack(_loc3_,"提示",3,rewardAndSuit);
               _loc1_.pustProp(_loc2_);
               _loc1_.yesLabel = "领取并穿戴";
               _loc1_.noCallBack = rewardAndSuit;
               PromptWindowControl.getInstance().prompt(_loc1_);
            }
         }
      }
      
      private function rewardAndSuit() : void
      {
         requestPumpkinReward();
      }
      
      private function rewardB() : void
      {
         if(checkPackEnable())
         {
            requestPumpkinReward();
         }
      }
      
      public function checkRewarded() : Boolean
      {
         return m_funcData.rewarded > 0;
      }
      
      public function requestPumpkinReward(param1:int = 0) : void
      {
         HalloweenSend.requestDaqiaoReward(param1);
      }
      
      public function checkPackEnable() : Boolean
      {
         return CommonUtils.checkBagEnoughWithNum(1,0);
      }
      
      public function daqiaoRewardSuccess() : void
      {
         if(m_flowerPanel && m_flowerPanel.isPopUp)
         {
            return;
         }
         var _loc2_:PropBaseData = FashionDataControl.getInstance().getPropByItemId(300454);
         if(_loc2_)
         {
            FashionDataControl.getInstance().changeStation(5,2,_loc2_.index,9);
         }
         Global.g_LocalEvents.removeEventListener("STORY_OVER",m_callback);
         NewStoryModule.getInstance().startStory(500069);
         var _loc1_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         KingdomModule.getInstance().updateChildFunc(_loc1_);
      }
      
      private function m_callback(param1:NewStoryEvent) : void
      {
      }
      
      public function openPumpkinStory() : void
      {
         var _loc1_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(checkPumpkinRewarded())
         {
            _loc1_ = "你是否要重温小乔被救走的场面？";
            _loc2_ = new PromptMsgCanCallBack(_loc1_,"南瓜记忆",4,onShowMovie);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         NewStoryModule.getInstance().startStory(500056);
      }
      
      public function openYujiStory() : void
      {
         NewStoryModule.getInstance().startStory(500069);
      }
      
      public function isPumpkinAdventure(param1:int) : Boolean
      {
         switch(param1)
         {
            case 206001:
            case 206204:
            case 206504:
            case 206804:
               break;
            default:
               return false;
         }
         return true;
      }
      
      public function openFlowerPanel() : void
      {
         if(m_flowerPanel)
         {
            m_flowerPanel.show();
         }
      }
      
      private function onCallBack(param1:NewStoryEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onCallBack);
         if(m_panel != null && isOpen == true)
         {
            m_panel.setGhostBar();
         }
      }
      
      public function checkPumpkinRewarded() : Boolean
      {
         return m_funcData.rewarded > 1;
      }
      
      public function onOpenPumpkinRewardStory() : void
      {
         NewStoryModule.getInstance().startStory(500073);
      }
      
      private function onShowMovieEnd() : void
      {
         NewStoryModule.getInstance().startStory(500075);
      }
      
      private function onShowMovie() : void
      {
         NewStoryModule.getInstance().onPlayStoryMovie("ResoveXiaoQiao");
      }
   }
}

