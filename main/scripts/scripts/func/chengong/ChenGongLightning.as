package func.chengong
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.horseactivity.ChangeBattleView;
   import func.horseactivity.HorseData;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.chengong.ChenGongSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   import utils.DateManage;
   
   public class ChenGongLightning extends WindowPage
   {
      
      private var m_vecSkills:Vector.<ChenGongSkillItem>;
      
      private var m_btnLearnSkill:F_button;
      
      private var m_vecStarNum:Vector.<F_label>;
      
      private var m_mcBar:F_progressBar;
      
      private var m_txtLinghtningNum:F_label;
      
      private var m_mcLinghtningNum:MovieClip;
      
      private var m_vecRewards:Vector.<F_absGrid>;
      
      private var m_txtBattleName:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_btnStart:F_button;
      
      private var m_btnChange:F_button;
      
      private var m_mcBattle:MovieClip;
      
      private var m_btnRec:F_button;
      
      private var m_txtTime2:F_label;
      
      private var m_changeBattleView:ChangeBattleView;
      
      private var count:int;
      
      public function ChenGongLightning(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         m_vecSkills = new Vector.<ChenGongSkillItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_vecSkills.push(new ChenGongSkillItem(m_content["fla_mcSkill" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_mcBar = new F_progressBar(m_content["fla_mcProgress"]);
         m_mcBar.maxValue = ChenGongController.instance.getLightningNumByIndex(5);
         m_mcBar.nowValue = ChenGongController.instance.getLightningNumByIndex(5);
         m_mcLinghtningNum = m_content["fla_mcLightningNum"];
         m_txtLinghtningNum = new F_label(m_mcLinghtningNum["fla_txtCount"]);
         m_txtLinghtningNum.text = "";
         m_mcLinghtningNum.mouseChildren = false;
         m_mcLinghtningNum.mouseEnabled = false;
         m_vecRewards = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            m_vecRewards.push(new F_absGrid(_loc1_,m_content["fla_mcReward" + _loc1_]));
            _loc1_++;
         }
         m_txtBattleName = new F_label(m_content["fla_txtBattleName"]);
         m_txtTime = new F_label(m_content["fla_txtTime"]);
         m_txtTime.text = "";
         m_txtTime2 = new F_label(m_content["fla_txtTime2"]);
         m_txtTime2.text = "";
         m_btnChange = new F_button(m_content["fla_btnChangeBattle"]);
         m_btnStart = new F_button(m_content["fla_btnStart"]);
         m_btnChange.addEventListener("click",onChangeBattle);
         m_btnStart.addEventListener("click",onStart);
         m_btnRec = new F_button(m_content["fla_btnReward"]);
         m_btnRec.addEventListener("click",onClickRecReward);
         m_btnRec.appGrey(true);
         m_mcBattle = m_content["fla_mcBattle"];
         m_mcBattle.gotoAndStop(1);
         m_btnLearnSkill = new F_button(m_content["fla_btnMaShang"]);
         m_btnLearnSkill.addEventListener("click",onLearnSkill);
      }
      
      override public function addInit() : void
      {
      }
      
      override public function removeInit() : void
      {
      }
      
      private function onLearnSkill(param1:MouseEvent) : void
      {
         if(ModuleManager.getInstance().isOpen(StaticModule.name_SkillLearn))
         {
            ModuleManager.getInstance().closePanel(StaticModule.name_SkillLearn);
         }
         else
         {
            ModuleManager.getInstance().openPanel(StaticModule.name_SkillLearn);
         }
      }
      
      private function onChangeBattle(param1:MouseEvent) : void
      {
         if(m_changeBattleView == null)
         {
            m_changeBattleView = new ChangeBattleView();
         }
         m_changeBattleView.show();
      }
      
      public function onCloseBattleChoose() : void
      {
         if(m_changeBattleView == null)
         {
            return;
         }
         m_changeBattleView.hide();
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(HorseData.getInstance().isHasReward())
         {
            onShowGetreward();
            return;
         }
         var _loc2_:int = int(GameData.me.soulID);
         if(_loc2_ != 10083)
         {
            PromptControl.getInstance().autoDestroyText("只有出战陈宫才能开始游戏哦");
            return;
         }
         var _loc3_:int = ChenGongController.instance.getCurBattleId();
         RoomControl.getInstance().requestAccessToOnePass(_loc3_);
         ChenGongController.instance.onClosePanel();
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      private function exitToWorld(param1:GameEvent) : void
      {
         Global.g_NetEvents.removeEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
         ChenGongController.instance.onOpenPanel();
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc3_:int = ChenGongController.instance.iCurSeletedBattleIndex;
         m_mcBattle.gotoAndStop(_loc3_);
         var _loc6_:String = ChenGongController.instance.getAlpacaXMLStr(_loc3_,"Name");
         m_txtBattleName.text = _loc6_ + "   奖励：";
         ChenGongController.instance.updateRewardList(_loc3_,m_vecRewards);
         var _loc4_:int = ChenGongController.instance.iStarNum;
         m_txtLinghtningNum.text = "" + _loc4_;
         m_mcBar.nowValue = ChenGongController.instance.getProgress();
         var _loc5_:Number = m_mcBar.nowValue / m_mcBar.maxValue * 480 + 230;
         m_mcLinghtningNum.x = _loc5_ - 110;
         var _loc7_:int = ChenGongController.instance.getBattleIdByIndex(_loc3_ - 1);
         var _loc2_:int = ChenGongController.instance.getBattleRewardBtnState(_loc7_);
         if(_loc2_ == 2)
         {
            m_btnRec.appGrey(false);
         }
         else
         {
            m_btnRec.appGrey(true);
         }
         for each(var _loc8_:ChenGongSkillItem in m_vecSkills)
         {
            _loc8_.updatSkill();
         }
         if(m_changeBattleView)
         {
            m_changeBattleView.updateData();
         }
      }
      
      private function onClickRecReward(param1:MouseEvent) : void
      {
         var _loc2_:int = ChenGongController.instance.getBattleIdByIndex(ChenGongController.instance.iCurSeletedBattleIndex - 1);
         ChenGongSend.requestHorseRewardData(_loc2_);
      }
      
      private function onShowGetreward() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "你有奖励未领取，请领取后再开始游戏哦";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",1);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function updateEnterPassBtn() : void
      {
         count = RoomControl.getInstance().getAdventuneTime(206601);
         var _loc2_:int = ChenGongController.instance.isLeftEnterPassTime();
         var _loc1_:int = ChenGongController.instance.CDTimeEnterPass();
         if(_loc1_ <= 0 && _loc2_ > 0 && count > 0)
         {
            m_btnStart.enabled = true;
            _loc1_ = 0;
         }
         else
         {
            m_btnStart.enabled = false;
         }
         if(_loc1_ <= 0)
         {
            m_txtTime.visible = false;
         }
         else
         {
            m_txtTime.visible = true;
         }
         var _loc3_:String = DateManage.getInstance().getChangeTimeFormat(_loc1_);
         m_txtTime.text = "雷电重置时间：" + _loc3_;
         m_txtTime2.text = " 剩余进入次数:" + count + "（GP+1次,周末+1次 ）";
      }
   }
}

