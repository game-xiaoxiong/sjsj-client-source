package func.BeastRace
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataSoulAvatarControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.ServerList;
   import data.beast.BeastIntXmlData;
   import data.beast.BeastXmlData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.PKRace.PKRaceControl;
   import net.protocol.beastRace.Send;
   import ui.commonComponent.CommonWindow;
   import ui.newGuide.panel.Monster4StoryAnimation;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import ui.soul.beast.BeastInfoPanel;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.group.F_numGroup;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class BeastRacePanel extends CommonWindow
   {
      
      private static var STAGE_NAME:Array = ["","一","二","三","四"];
      
      private static var STAGE_TYPE:Array = ["","逆流","奔雷","业火","流风"];
      
      private static var STAGE_TITLE:Array = ["","大将军","卫将军","后将1阶","后将2阶","后将3阶","军侯1阶","军侯2阶","军侯3阶"];
      
      private static var STATE_SCORE:Array = [0,1100,1200,1300,1500,1700,1900,2000];
      
      private static var STAGE_TITLE1:Array = ["","军侯3阶","军侯2阶","军侯1阶","后将3阶","后将2阶","后将1阶","卫将军"];
      
      private var m_startGameBtn:F_button;
      
      private var m_helpBtn:F_button;
      
      private var m_matchPanel:BeastRaceMatchPanel;
      
      private var m_helpPanel:BeastRaceHelpPanel;
      
      private var m_rankPanel:BeastRaceRankPanel;
      
      private var m_normalReward:BeastRaceRewardPanel;
      
      private var m_autoMatch:Boolean;
      
      private var m_txtWinRate:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_rewardBtn:F_button;
      
      private var m_rankBtn:F_button;
      
      private var m_txtBeastName:F_label;
      
      private var m_beastSkillGrid:F_absGrid;
      
      private var m_combatEff:F_numGroup;
      
      private var m_animation:Monster4StoryAnimation;
      
      private var m_txtSoulName:F_label;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var _beastXmlData:BeastXmlData;
      
      private var _beastIntXmlData:BeastIntXmlData;
      
      private var m_txtStage:F_label;
      
      private var m_txtTitle:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_beastItems:Vector.<BeastRaceBattleGrid>;
      
      private var m_slotSoulData:SoulSlotData;
      
      private var _beastData:Array;
      
      public function BeastRacePanel()
      {
         super();
         closeByEsc = false;
      }
      
      private function initListener() : void
      {
         m_helpBtn.addEventListener("click",onHelpClick);
         m_startGameBtn.addEventListener("click",onStartGame);
         m_rewardBtn.addEventListener("click",onRewardClick);
         m_rankBtn.addEventListener("click",onRankClick);
      }
      
      private function onRewardClick(param1:MouseEvent) : void
      {
         m_normalReward.visible = true;
         Send.sendGetBeastRaceRewardInfo();
      }
      
      public function updateNormalRewardStatus() : void
      {
         m_normalReward.refresh();
      }
      
      private function onRankClick(param1:MouseEvent) : void
      {
         m_rankPanel.visible = true;
         Send.sendGetBeastRaceRankInfo();
      }
      
      public function changeSuccess() : void
      {
         m_changePanel.visible = false;
      }
      
      private function onHelpClick(param1:MouseEvent) : void
      {
         m_helpPanel.visible = true;
         m_helpPanel.refresh();
      }
      
      private function checkOverMatchTime(param1:int) : Boolean
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         return _loc2_ > param1 && _loc2_ < param1 + 100;
      }
      
      private function checkInMatchTime(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         return _loc3_ > param1 && _loc3_ < param2;
      }
      
      private function onStartGame(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         if(!_beastXmlData)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("天命兽配置错误");
            return;
         }
         var _loc4_:SkillData = GameData.g_skillList.getSkill(_beastXmlData.skillId);
         if(!_loc4_)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("当前天命兽无学习到技能，麻烦重新出战后再匹配");
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(m_slotSoulData.ball.itemId).name;
            _loc3_ = new Array({
               "lineId":ServerList.lineId,
               "uid":GameData.me.id,
               "userName":GameData.me.name,
               "date":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "result":"天命兽未学习技能",
               "soulDetail":_loc2_,
               "beastSkillId":_beastXmlData.skillId
            });
            ReportLogUtils.send(_loc3_,"beastSkillError");
            return;
         }
         if(!BeastRaceControl.getInstance().checkOpenTime())
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("匹配时间：10:00:00-13:00:00,20:00:00-23:00:00");
            return;
         }
         if(BeastRaceControl.getInstance().checkDropLine())
         {
            return;
         }
         m_autoMatch = true;
         if(RoomControl.getInstance().checkInRoomType(52))
         {
            startMatch();
         }
         else
         {
            createRoom();
         }
      }
      
      public function updateRankData() : void
      {
         this.m_rankPanel.refresh();
      }
      
      public function createRoom() : void
      {
         RoomControl.getInstance().createWheelRoom(52);
      }
      
      public function startMatch() : void
      {
         if(m_autoMatch)
         {
            m_matchPanel.visible = true;
            m_matchPanel.setMatchTime();
            m_matchPanel.startMatch();
         }
         m_autoMatch = false;
      }
      
      public function matchSuccess() : void
      {
         m_matchPanel.close();
      }
      
      override public function hide() : void
      {
         if(RoomControl.getInstance().checkInRoomType(52))
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         super.hide();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         m_mainView.x = 290;
         m_mainView.y = 5;
         super.abs_initChildrenName();
         m_beastItems = new Vector.<BeastRaceBattleGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            m_beastItems.push(new BeastRaceBattleGrid(m_mainView["fla_mcBeastBattle"]["fla_mcBeastItem" + _loc2_] as MovieClip,_loc2_));
            _loc2_++;
         }
         m_rewardBtn = new F_button(m_mainView["fla_btnReward"]);
         m_rankBtn = new F_button(m_mainView["fla_btnRank"]);
         m_startGameBtn = new F_button(m_mainView["fla_btnMatch"]);
         m_helpBtn = new F_button(m_mainView["fla_btnHelp"]);
         m_txtWinRate = new F_label(m_mainView["fla_mcRaceInfo"]["fla_txtRate"]);
         m_txtCount = new F_label(m_mainView["fla_mcRaceInfo"]["fla_txtCount"]);
         m_txtBeastName = new F_label(m_mainView["fla_mcBeastInfo"]["fla_txtBeastName"]);
         m_combatEff = new F_numGroup(m_mainView["fla_mcBeastInfo"]["fla_mcCombatEff"]);
         m_beastSkillGrid = new F_absGrid(1,m_mainView["fla_mcBeastInfo"]["fla_skillGrid"]);
         var _loc3_:MovieClip = m_mainView["fla_mcBeastInfo"]["fla_mcContainer"];
         m_animation = new Monster4StoryAnimation();
         _loc3_.addChild(m_animation);
         m_txtSoulName = new F_label(m_mainView["fla_mcSoul"]["fla_txtSoulName"]);
         m_mcAvatarHolder = m_mainView["fla_mcSoul"]["fla_mcAvatarHolder"] as MovieClip;
         m_avatar = new F_soulFrame(m_mcAvatarHolder,true);
         var _loc1_:MovieClip = m_mainView["fla_mcStage"];
         m_txtStage = new F_label(_loc1_["fla_txtStage"]);
         m_txtTitle = new F_label(_loc1_["fla_txtTitle"]);
         m_txtScore = new F_label(_loc1_["fla_txtScore"]);
         m_matchPanel = new BeastRaceMatchPanel(null,this);
         m_matchPanel.visible = false;
         m_matchPanel.x = 32;
         m_matchPanel.y = 166;
         m_helpPanel = new BeastRaceHelpPanel(null,this);
         m_helpPanel.visible = false;
         m_helpPanel.x = 232;
         m_helpPanel.y = 80;
         m_rankPanel = new BeastRaceRankPanel(null,this);
         m_rankPanel.visible = false;
         m_rankPanel.x = 80;
         m_rankPanel.y = -81;
         m_normalReward = new BeastRaceRewardPanel(null,this);
         m_normalReward.visible = false;
         m_normalReward.x = 80;
         m_normalReward.y = 22;
         initListener();
         addElement(m_mainView);
         m_mainView.addChild(m_matchPanel.content);
         m_mainView.addChild(m_helpPanel.content);
         m_mainView.addChild(m_normalReward.content);
         m_mainView.addChild(m_rankPanel.content);
         Global.g_LocalEvents.addEventListener("SOUL_SUIT_CHANGE",changeSoulHandler);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         m_layer = 7;
         exclusiveType = 2;
         tabEnabled = false;
         resourceName = "BeastRace_RES";
         mainViewClass = "SJ_BeastRace_MainPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refreshData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refreshData();
      }
      
      private function refreshData() : void
      {
         showPanel();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         staticCFG.isPK2Compete = PKRaceControl.getInstance().pk2CompeteStatus;
         staticCFG.isPK3Compete = PKRaceControl.getInstance().pk3CompeteStatus;
         PKRaceControl.getInstance().pk2CompeteStatus = false;
         PKRaceControl.getInstance().pk3CompeteStatus = false;
         this.windowClose();
      }
      
      public function updateData() : void
      {
         if(m_txtWinRate)
         {
            m_txtWinRate.text = BeastRaceControl.getInstance().winRate / 100 + "%";
            m_txtCount.text = BeastRaceControl.getInstance().totalCount.toString();
            if(_beastData)
            {
               this.m_animation.resetMonsterData(_beastData[0]);
            }
            showStageInfo();
         }
      }
      
      private function showSoulInfo() : void
      {
         this.m_txtSoulName.text = DataSoulAvatarControl.getInstance().getSoulAvata(m_slotSoulData.ball.itemId).name;
         m_avatar.resetSoul(m_slotSoulData.ball.itemId,m_slotSoulData.ball.soulSkinItem);
      }
      
      public function refreshBeast() : void
      {
         showBattleBeastInfo();
         refreshBeastList();
      }
      
      public function showStageInfo() : void
      {
         this.m_txtStage.text = "当前赛季:" + STAGE_TYPE[BeastRaceControl.getInstance().stageType] + "第" + STAGE_NAME[BeastRaceControl.getInstance().stage] + "赛季";
         this.m_txtTitle.text = "";
         if(BeastRaceControl.getInstance().myTitle > 0)
         {
            this.m_txtTitle.text = "天命-" + STAGE_TITLE[BeastRaceControl.getInstance().myTitle];
         }
         this.m_txtScore.text = "当前积分:" + BeastRaceControl.getInstance().myScore + "(预计段位:" + getStr() + ")";
      }
      
      private function getStr() : String
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = "无段位";
         if(BeastRaceControl.getInstance().myRank > 0)
         {
            return "天命-" + STAGE_TITLE[1];
         }
         _loc2_ = 0;
         while(_loc2_ < STATE_SCORE.length)
         {
            if(BeastRaceControl.getInstance().myScore >= STATE_SCORE[_loc2_])
            {
               _loc1_ = _loc2_;
            }
            _loc2_++;
         }
         if(_loc1_ > 0)
         {
            _loc3_ = "天命-" + STAGE_TITLE1[_loc1_];
         }
         return _loc3_;
      }
      
      public function refreshBeastList() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_beastItems[_loc1_].setData(this.m_slotSoulData);
            _loc1_++;
         }
      }
      
      public function showBattleBeastInfo() : void
      {
         var _loc1_:String = null;
         var _loc2_:PropBaseData = null;
         var _loc3_:String = null;
         if(this.m_slotSoulData.ball.beastSlot == 0)
         {
            this.hide();
            return;
         }
         _beastData = this.m_slotSoulData.ball.getBeastInfo(this.m_slotSoulData.ball.beastSlot);
         _beastXmlData = SoulModel.getInstance().getBeastBase().getValue(_beastData[0]);
         if(_beastXmlData)
         {
            this.m_animation.resetMonsterData(_beastData[0]);
            this.m_beastSkillGrid.addOrUpdateIcon(GameData.g_skillAll.getSkill(_beastXmlData.skillId));
            _beastIntXmlData = SoulModel.getInstance().getBeastInt().getValue(_beastData[2]);
            _loc1_ = "";
            _loc2_ = GameData.g_propList.getProp(_beastData[0]);
            if(_loc2_)
            {
               _loc1_ = _loc2_.name;
            }
            _loc3_ = "[" + BeastInfoPanel.ELEMETN_NAME[_beastXmlData.element] + "]·" + _loc1_;
            this.m_txtBeastName.htmlText = TypeSetting.nameQuality(_loc3_,_beastData[2]);
            this.refreshCombat(_beastData);
         }
      }
      
      private function refreshCombat(param1:Array) : void
      {
         var _loc3_:Number = 0;
         var _loc2_:Number = 0;
         var _loc4_:Number = 0;
         if(_beastXmlData)
         {
            _loc3_ = _beastXmlData.startParam[0] + (param1[3] - 1) * _beastXmlData.attrInt[0] * SoulModel.SOUL_BEAST_ABILITY[param1[1]];
            _loc2_ = _beastXmlData.startParam[1] + (param1[3] - 1) * _beastXmlData.attrInt[1] * SoulModel.SOUL_BEAST_ABILITY[param1[1]];
            _loc4_ = _beastXmlData.startParam[2] + (param1[3] - 1) * _beastXmlData.attrInt[2] * SoulModel.SOUL_BEAST_ABILITY[param1[1]];
         }
         var _loc5_:Number = 2000 * param1[1] / 20 * param1[3] / 20;
         var _loc6_:int = (_loc3_ * _beastIntXmlData.rate + _loc5_ + _loc2_ * _beastIntXmlData.rate * 40 + _loc4_ * _beastIntXmlData.rate * 8) / 15;
         m_combatEff.NumValue = _loc6_;
      }
      
      public function showPanel() : void
      {
         this.m_slotSoulData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(this.m_slotSoulData)
         {
            showSoulInfo();
            refreshBeast();
            updateData();
         }
      }
      
      private function changeSoulHandler(param1:LocalEvent) : void
      {
         this.showPanel();
      }
   }
}

