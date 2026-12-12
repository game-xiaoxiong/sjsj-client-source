package func.sportGameThird
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataBackpackControl;
   import control.map.MapControl;
   import control.pass.PassControl;
   import control.prompt.PromptWindowControl;
   import control.vibrate.VibrateControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import func.dragonVally.ui.dragonValley.dragonMedal.MedalControl;
   import func.specialReward.SpecialRewardControl;
   import func.sportGameThird.data.SportActivityData;
   import func.sportGameThird.data.SportAttendData;
   import func.sportGameThird.data.SportChiBiData;
   import func.sportGameThird.data.SportExchangeData;
   import func.sportGameThird.data.SportGameChibiConfigData;
   import func.sportGameThird.data.SportGameChibiConfigDataItem;
   import func.sportGameThird.data.SportGameSoulStarConfigData;
   import func.sportGameThird.data.SportGameSoulStarConfigDataItem;
   import func.sportGameThird.data.SportNationData;
   import func.sportGameThird.data.SportScoreData;
   import func.sportGameThird.data.SportSpyData;
   import func.sportGameThird.data.SportTorchData;
   import func.sportGameThird.protocal.ChiBiSend;
   import func.sportGameThird.protocal.SportSend;
   import func.sportGameThird.ui.SportGameActivityPanel;
   import func.sportGameThird.ui.SportGameAnnouncePanel;
   import func.sportGameThird.ui.SportGameAttendRulePanel;
   import func.sportGameThird.ui.SportGameChiBiChooseSoul;
   import func.sportGameThird.ui.SportGameChiBiEnter;
   import func.sportGameThird.ui.SportGameChiBiPanel;
   import func.sportGameThird.ui.SportGameChiBiRule;
   import func.sportGameThird.ui.SportGameCountryBuffPanel;
   import func.sportGameThird.ui.SportGameResetNationPanel;
   import func.sportGameThird.ui.SportGameScorePanel;
   import func.sportGameThird.ui.SportGameTreasurePanel;
   import func.sportGameThird.ui.lottery.SportGameLotteryPanel;
   import func.sportGameThird.ui.subPage.SportGameHeroRank;
   import func.sportGameThird.ui.subPage.SportGameSeeOtherPanel;
   import func.springSoulBack.QuestionBtnControl;
   import net.protocol.activity.laborday.LabordaySend;
   import net.protocol.map.Send;
   import net.protocol.sports.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonActivityControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.StoryAddGuideToPlayerControl;
   import utils.easing.TweenUtil;
   
   public class SportGameThirdControl extends CommonActivityControl
   {
      
      public static const PANEL_ANNOUNCE:int = 1;
      
      public static const PANEL_ATTEND_RULE:int = 2;
      
      public static const PANEL_SCORE_INFO:int = 3;
      
      public static const PANEL_TREASURE:int = 4;
      
      public static const PANEL_ACTIVITY:int = 5;
      
      public static const PANEL_LOTTERY:int = 6;
      
      public static const PANEL_RESET_NATION:int = 7;
      
      public static const PANEL_CHIBI:int = 8;
      
      public static const PANEL_CHIBI_SETTING:int = 9;
      
      public static const PANEL_CHIBI_ENTER:int = 10;
      
      public static const PANEL_CHIBI_RULE:int = 11;
      
      public static const PANEL_MALL_ITEM:int = 12;
      
      public static const SPORTS_EVENT_PK3V3_WIN:int = 11;
      
      public static const SPORTS_EVENT_PK3V3_LOSE:int = 12;
      
      public static const SPORTS_EVENT_CHEST_PASS:int = 21;
      
      public static const SPORTS_EVENT_RACE_CLEAR:int = 31;
      
      public static const SPORTS_EVENT_BEACON_CLEAR:int = 41;
      
      public static const SPORTS_EVENT_SWORD_CLEAR:int = 51;
      
      public static const SPORTS_EVENT_CROSS_CLEAR:int = 61;
      
      public static const SPORTS_EVENT_SPEED_CLEAR:int = 71;
      
      public static const COLLECT_TIME:int = 3;
      
      public static const FUNC_TREASURE:int = 1;
      
      public static const FUNC_PERSON_SCORE:int = 2;
      
      public static const ITEM_TORCH:int = 300785;
      
      public static const ITEM_REWARD_TORCH:int = 18159;
      
      public static const ITEM_TREASURE:int = 30204;
      
      public static const ITEM_REWARD:int = 18492;
      
      public static const ITEM_RED_PACKET:int = 18569;
      
      public static const ITEM_WUBI:int = 30398;
      
      private static var g_instance:SportGameThirdControl;
      
      public static const ITEM_SUIT_ARR:Array = [18492];
      
      private var m_dataAttend:SportAttendData;
      
      private var m_dataTorch:SportTorchData;
      
      private var m_dataScore:SportScoreData;
      
      private var m_dataActivity:SportActivityData;
      
      private var m_dataExchange:SportExchangeData;
      
      private var m_dataNation:SportNationData;
      
      private var m_dataChiBi:SportChiBiData;
      
      private var m_dataSpy:SportSpyData;
      
      public var _leftCount:int;
      
      public var HIDE_MSG:Boolean = false;
      
      private var m_rewardTage:Boolean = false;
      
      private var m_nowStep:int = 1;
      
      private var m_nowRewardStep:int;
      
      private var m_nowRank:Array;
      
      private var m_consumeNum:int;
      
      public var _clip:Boolean = false;
      
      public var m_selectPos:int;
      
      public var m_selectGuo:int;
      
      public var m_isGet:int;
      
      public var m_pos1:int;
      
      public var m_pos2:int;
      
      public var m_pos3:int;
      
      public var m_pos4:int;
      
      public var m_myCoinNum:int;
      
      public var m_SpyScore:int;
      
      public var m_Grade:int;
      
      public var m_FinalGrade:int;
      
      public var m_TodayGrade:int;
      
      public var m_Other:int;
      
      public var m_Rank:int;
      
      public var m_exchList:Array = [];
      
      public var m_isBuyCard:int;
      
      public var m_isGetFree:int;
      
      public var m_limitCount:int;
      
      public var m_leftDay:int;
      
      public var m_heroList:Array = [];
      
      public var m_wubiNum:int;
      
      public var m_myTotalScore:int;
      
      private var m_heroRankPanel:SportGameHeroRank;
      
      private var m_seeOtherPanel:SportGameSeeOtherPanel;
      
      private var m_scorePanel:SportGameScorePanel;
      
      private var m_chiBiPanel:SportGameChiBiPanel;
      
      private var m_progressBar:MovieClip;
      
      private var m_picking:Boolean = false;
      
      private var m_dropItemArr:Array;
      
      private var m_showTipLock:Boolean = false;
      
      private var m_messageBtn:MovieClip;
      
      private var m_rewardCount:int;
      
      private var m_arrStar:Array;
      
      private var m_iVoteCnt:int;
      
      private var m_arrVote:Array;
      
      private var m_countryBuffPanel:SportGameCountryBuffPanel;
      
      public function SportGameThirdControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_dataAttend = new SportAttendData();
         m_dataTorch = new SportTorchData();
         m_dataScore = new SportScoreData();
         m_dataSpy = new SportSpyData();
         m_dataActivity = new SportActivityData();
         m_dataExchange = new SportExchangeData();
         m_dataNation = new SportNationData();
         m_dataChiBi = new SportChiBiData();
      }
      
      public static function getInstance() : SportGameThirdControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new SportGameThirdControl();
         return g_instance;
      }
      
      public function get dataChiBi() : SportChiBiData
      {
         return m_dataChiBi;
      }
      
      public function get dataNation() : SportNationData
      {
         return m_dataNation;
      }
      
      public function get dataExchange() : SportExchangeData
      {
         return m_dataExchange;
      }
      
      public function set dataExchange(param1:SportExchangeData) : void
      {
         m_dataExchange = param1;
      }
      
      public function get rewardCount() : int
      {
         return m_rewardCount;
      }
      
      public function set rewardCount(param1:int) : void
      {
         m_rewardCount = param1;
      }
      
      public function get dataActivity() : SportActivityData
      {
         return m_dataActivity;
      }
      
      public function get dataScore() : SportScoreData
      {
         return m_dataScore;
      }
      
      public function get dataSpy() : SportSpyData
      {
         return m_dataSpy;
      }
      
      public function get rewardTage() : Boolean
      {
         return m_rewardTage;
      }
      
      public function set rewardTage(param1:Boolean) : void
      {
         m_rewardTage = param1;
      }
      
      public function get dataTorch() : SportTorchData
      {
         return m_dataTorch;
      }
      
      public function get dataAttend() : SportAttendData
      {
         return m_dataAttend;
      }
      
      public function get nowStep() : int
      {
         return m_nowStep;
      }
      
      public function set nowStep(param1:int) : void
      {
         m_nowStep = param1;
      }
      
      public function get nowRewardStep() : int
      {
         return m_nowRewardStep;
      }
      
      public function set nowRewardStep(param1:int) : void
      {
         m_nowRewardStep = param1;
      }
      
      public function get nowRank() : Array
      {
         return m_nowRank;
      }
      
      public function set nowRank(param1:Array) : void
      {
         m_nowRank = param1;
      }
      
      public function get consumeNum() : int
      {
         return m_consumeNum;
      }
      
      public function set consumeNum(param1:int) : void
      {
         m_consumeNum = param1;
      }
      
      override public function abs_createPanel(param1:int) : CommonWindow
      {
         switch(param1 - 1)
         {
            case 0:
               SportSend.requestSportsAttendInfo();
               return new SportGameAnnouncePanel();
            case 1:
               return new SportGameAttendRulePanel();
            case 2:
               return new SportGameScorePanel();
            case 3:
               return new SportGameTreasurePanel();
            case 4:
               ZhouYuActivitySend.requestAllData();
               return new SportGameActivityPanel();
            case 5:
               LabordaySend.requestBadgeInfo();
               MedalControl.getInstance().checkAndChangeMissionStatus();
               return new SportGameLotteryPanel();
            case 6:
               return new SportGameResetNationPanel();
            case 7:
               return new SportGameChiBiPanel();
            case 8:
               return new SportGameChiBiChooseSoul();
            case 9:
               return new SportGameChiBiEnter();
            case 10:
               return new SportGameChiBiRule();
            case 11:
               return new SportGameMallPanel();
            default:
               return null;
         }
      }
      
      public function openHeroRankPanel() : void
      {
         if(!m_heroRankPanel)
         {
            m_heroRankPanel = new SportGameHeroRank();
         }
         if(!m_heroRankPanel.isPopUp)
         {
            m_heroRankPanel.show();
         }
         SportSend.requestHeroRank(1);
      }
      
      public function updateHeroRankPanel() : void
      {
         if(m_heroRankPanel)
         {
            m_heroRankPanel.update();
         }
      }
      
      public function openSeeOtherPanel() : void
      {
         if(!m_seeOtherPanel)
         {
            m_seeOtherPanel = new SportGameSeeOtherPanel();
         }
         if(!m_seeOtherPanel.isPopUp)
         {
            m_seeOtherPanel.show();
         }
      }
      
      public function updateSeeOtherPanel() : void
      {
         if(m_seeOtherPanel)
         {
            m_seeOtherPanel.update();
         }
      }
      
      public function openSocrePanel() : void
      {
         if(!m_scorePanel)
         {
            m_scorePanel = new SportGameScorePanel();
         }
         if(!m_scorePanel.isPopUp)
         {
            m_scorePanel.show();
         }
      }
      
      public function openChiBiPanel() : void
      {
         if(!m_chiBiPanel)
         {
            m_chiBiPanel = new SportGameChiBiPanel();
         }
         if(!m_chiBiPanel.isPopUp)
         {
            m_chiBiPanel.show();
         }
         this.HIDE_MSG = true;
         ChiBiSend.request_campaign_data();
      }
      
      public function updateChiBiPanel() : void
      {
         if(m_chiBiPanel)
         {
            m_chiBiPanel.updateItemChiBi();
         }
         this.updateChiBiRedPoint();
      }
      
      public function checkIsTreasurePass() : Boolean
      {
         if(PassControl.getInstance().cachePassData)
         {
            if(PassControl.getInstance().cachePassData.passType == 16)
            {
               return true;
            }
         }
         return false;
      }
      
      private function startCollect() : void
      {
         if(m_progressBar == null)
         {
            m_progressBar = Global.g_ResourcesManager.getResForDisObj("InstanceView_CollectProgress_Mc") as MovieClip;
         }
         StoryAddGuideToPlayerControl.getInstance().showCollectProgress(m_progressBar);
         var _loc1_:MovieClip = m_progressBar["fla_mcBar"];
         _loc1_.x = -79;
         TweenUtil.tweenTo(_loc1_,3,{
            "x":4,
            "onComplete":pickUp
         });
      }
      
      public function receiveKeycode(param1:int) : void
      {
         if(m_dropItemArr && m_dropItemArr.length > 0)
         {
            if(m_picking == false)
            {
               if(this.checkRedPacketCollect())
               {
                  if(param1 == 85)
                  {
                     doPickUp();
                  }
               }
               else if(param1 == 74)
               {
                  doPickUp();
               }
            }
         }
         else if(param1 == 74 && m_picking == false && !this.checkRedPacketCollect())
         {
            VibrateControl.getInstance().addVibrateByCFGID(GameData.me.id,GameData.me,-1,0);
            PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>走到宝箱附近，再按J！</font>");
         }
      }
      
      private function doPickUp() : void
      {
         m_picking = true;
         startCollect();
         SportGameThirdControl.getInstance().sendDropTreasure(1);
      }
      
      private function pickUp(param1:Object) : void
      {
         m_picking = false;
         stopCollect();
         SportGameThirdControl.getInstance().sendDropTreasure(2);
         m_dropItemArr.length = 0;
      }
      
      private function stopCollect() : void
      {
         if(m_progressBar == null)
         {
            return;
         }
         var _loc1_:MovieClip = m_progressBar["fla_mcBar"];
         TweenUtil.removeTween(_loc1_);
         StoryAddGuideToPlayerControl.getInstance().removeCollectProgress();
      }
      
      public function checkRedPacketCollect() : Boolean
      {
         return MapControl.getInstance().redPacketStatus >= 1 && Boolean(staticCFG.isHideScene()) && !GameData.g_isClassicMode;
      }
      
      public function checkRedPacketEffect() : Boolean
      {
         return MapControl.getInstance().redPacketStatus == 1 && Boolean(staticCFG.isHideScene()) && !GameData.g_isClassicMode;
      }
      
      public function checkIsNear(param1:Array) : void
      {
         m_dropItemArr = param1;
         if((checkIsTreasurePass() || this.checkRedPacketCollect()) && param1.length > 0)
         {
            if(m_showTipLock == false)
            {
               m_showTipLock = true;
               if(this.checkRedPacketCollect())
               {
                  StoryAddGuideToPlayerControl.getInstance().showPlayerGuide(5);
               }
               else
               {
                  StoryAddGuideToPlayerControl.getInstance().showPlayerGuide(2);
               }
            }
         }
         else
         {
            stopCollect();
            StoryAddGuideToPlayerControl.getInstance().clear();
            m_showTipLock = false;
         }
      }
      
      public function sendDropTreasure(param1:int = 1) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = checkRedPacketCollect();
         if(!m_dropItemArr || m_dropItemArr.length == 0)
         {
            PromptControl.getInstance().autoDestroyText("已被别人拾取");
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < m_dropItemArr.length)
         {
            if(_loc2_)
            {
               net.protocol.map.Send.sendRedPacketPick(m_dropItemArr[_loc3_].id,param1);
            }
            else
            {
               SportSend.request_chest_pass_pick(m_dropItemArr[_loc3_].id,param1);
            }
            _loc3_++;
         }
      }
      
      public function shineTheSportGameBtn() : void
      {
         if(m_dataTorch.isFirst && m_dataTorch.isHaveTorch == false)
         {
            if(m_messageBtn == null)
            {
               m_messageBtn = Global.g_ResourcesManager.getResForDisObj("NewInterface_Message_SportGame") as MovieClip;
               m_messageBtn.buttonMode = true;
            }
            QuestionBtnControl.getInstance().removeBtn(m_messageBtn);
            m_messageBtn.play();
            QuestionBtnControl.getInstance().pushDispObj(m_messageBtn,showCurrentReport,true);
         }
      }
      
      private function showCurrentReport() : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            PromptControl.getInstance().autoDestroyText("你是首发火炬手，快去领取火炬传递正能量吧");
            return;
         }
         openPanel(1);
      }
      
      public function calReward() : void
      {
         if(m_rewardCount == 0)
         {
            return;
         }
         var _loc2_:PropBaseData = GameData.g_propList.getProp(30204);
         _loc2_.curHeapNum = m_rewardCount;
         m_rewardCount = 0;
         var _loc3_:String = "恭喜你获得以下物品";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
         _loc1_.yesLabel = "确认";
         _loc1_.pustProp(_loc2_);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function getItemNum(param1:int) : int
      {
         switch(param1 - 30398)
         {
            case 0:
               return DataBackpackControl.getInstance().getCountBySubType(30398);
            default:
               return 0;
         }
      }
      
      public function pushStarList(param1:int) : void
      {
         if(!m_arrStar)
         {
            m_arrStar = [];
         }
         var _loc2_:SoulSlotData = new SoulSlotData();
         _loc2_.itemId = param1;
         _loc2_.ball = GameData.g_propList.getProp(param1);
         m_arrStar.push(_loc2_);
      }
      
      public function get StarList() : Array
      {
         return m_arrStar;
      }
      
      public function get VoteCnt() : int
      {
         return m_iVoteCnt;
      }
      
      public function set VoteCnt(param1:int) : void
      {
         m_iVoteCnt = param1;
      }
      
      public function setSoulStarDate(param1:int) : void
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:SportGameSoulStarConfigDataItem = SportGameSoulStarConfigData.getInstance().getSoulStar(param1);
         m_arrVote = [];
         if(_loc2_)
         {
            for each(var _loc4_:int in _loc2_.SoulID)
            {
               _loc3_ = new SoulSlotData();
               _loc3_.itemId = _loc4_;
               _loc3_.ball = GameData.g_propList.getProp(_loc4_);
               m_arrVote.push(_loc3_);
            }
         }
      }
      
      public function get VoteList() : Array
      {
         return m_arrVote;
      }
      
      public function getSportInfo() : void
      {
         SportSend.requestSportsAttendInfo();
      }
      
      public function openCountryBuffPanel() : void
      {
         if(!m_countryBuffPanel)
         {
            m_countryBuffPanel = new SportGameCountryBuffPanel();
         }
         if(!this.m_countryBuffPanel.isPopUp)
         {
            this.m_countryBuffPanel.show();
         }
         net.protocol.sports.Send.requestCountryData(GameData.me.country);
      }
      
      public function updateCountryBuff(param1:int, param2:int) : void
      {
         if(this.m_countryBuffPanel && this.m_countryBuffPanel.isPopUp)
         {
            this.m_countryBuffPanel.updateData(param1,param2);
         }
      }
      
      public function updateChiBiRedPoint() : void
      {
         var _loc4_:SportGameChibiConfigDataItem = null;
         var _loc1_:SportChiBiData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 1;
         while(_loc3_ <= 8)
         {
            _loc4_ = SportGameChibiConfigData.getInstance().getItemByIndex(_loc3_);
            _loc1_ = this.dataChiBi;
            if(_loc1_.passDic[_loc4_.passId] == 1)
            {
               _loc2_ += 1;
            }
            _loc3_++;
         }
         SpecialRewardControl.getInstance().updateCount(136,_loc2_);
      }
   }
}

