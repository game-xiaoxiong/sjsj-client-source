package ui.newSoulSkill
{
   import cfg.Global;
   import control.data.DataSoulPalace;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.gradualOpen.GradualOpenModule;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import module.StaticModule;
   import ui.base.BitmapNumber;
   import ui.newGuide.GuideMcControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class SoulSkillPanel extends F_window
   {
      
      private var m_skillVec:Vector.<OneSoulSkill>;
      
      private var m_mcSoulView:SoulSkillSlotView;
      
      private var m_mcSkillNormal:SoulSkillNormal;
      
      private var m_mcSkillForbidden:SoulSkillForbidden;
      
      private var m_btnQuickUse:F_button;
      
      private var m_mcCurExp:MovieClip;
      
      private var m_mcMask:MovieClip;
      
      private var m_myExp:BitmapNumber;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_enhance:SoulSkillEnhancePanel;
      
      public function SoulSkillPanel(param1:MovieClip = null)
      {
         super(param1);
         this.moveable = false;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         hasMask = true;
         m_resourceList = ["SoulSkillPanel"];
      }
      
      override protected function createChildren() : void
      {
         this.initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_SkillChangePanel_mc") as MovieClip;
         GuideMcControl.getInstance().pushMovieClip(m_mainView["fla_mcGuideMc"],1);
         m_mcSoulView = new SoulSkillSlotView(m_mainView["fla_mcSoulView"] as MovieClip,slotClickHandler);
         m_mcSkillNormal = new SoulSkillNormal(m_mainView["fla_mcSkillListNormal"] as MovieClip);
         m_mcSkillForbidden = new SoulSkillForbidden(m_mainView["fla_mcSkillListForbidden"] as MovieClip);
         m_btnQuickUse = new F_button(m_mainView["fla_btnQuickUse"] as SimpleButton);
         m_mcCurExp = m_mainView["fla_mcCurExp"] as MovieClip;
         this.pushMovingObject(m_mainView["fla_mcCurExp"] as MovieClip);
         m_mcMask = m_mainView["fla_mcMask"] as MovieClip;
         m_myExp = new BitmapNumber("SJ_SoulPalace_ExpNumber",23);
         m_myExp.x = m_mcCurExp.x + 55;
         m_myExp.y = m_mcCurExp.y + 5;
         this.m_mainView.addChild(m_myExp);
         var _loc1_:int = 0;
         this.m_skillVec = new Vector.<OneSoulSkill>();
         this.m_skillVec.push(new OneSoulSkill(m_mainView["fla_mcNormalAttack"] as MovieClip,1));
         this.pushMovingObject(m_mainView["fla_mcNormalAttack"] as MovieClip);
         this.m_skillVec.push(new OneSoulSkill(m_mainView["fla_mcTalentSkill"] as MovieClip,2));
         this.pushMovingObject(m_mainView["fla_mcTalentSkill"] as MovieClip);
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            this.pushMovingObject(m_mainView["fla_mcSkillListNormal"]["fla_mcActiveSkill" + (_loc1_ + 1)] as MovieClip);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            this.m_skillVec.push(new OneSoulSkill(m_mainView["fla_mcPassiveSkill" + (_loc1_ + 1)] as MovieClip,_loc1_ + 9));
            this.pushMovingObject(m_mainView["fla_mcPassiveSkill" + (_loc1_ + 1)]);
            _loc1_++;
         }
         m_enhance = new SoulSkillEnhancePanel(m_mainView["fla_mcEnhance"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_GUIDE_OPEN_SKILL_PANEL"));
         initListener();
         checkAndShowArrow();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         if(SoulSkillControl.getInstance()._banEnhancePanel && this.m_tabBar.selectIndex == 2)
         {
            this.m_tabBar.selectIndex = 1;
            PromptControl.getInstance().autoDestroyText("训练营中不能打开灵炼");
            return;
         }
         this.m_currentPage = this.m_tabBar.selectIndex;
         SoulSkillControl.getInstance().flipCard = 0;
         SoulSkillControl.getInstance()._fromPanel = 0;
         this.refresh();
      }
      
      private function slotClickHandler(param1:int) : void
      {
         SoulSkillControl.getInstance().changeSlot(param1);
         requestSkillRecommend();
      }
      
      private function requestSkillRecommend() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(_loc2_)
         {
            _loc1_ = int(_loc2_.ball.superEvolutionType);
            ZhenZhangLiaoSend.requestSkillRecommend(_loc2_.itemId,1,_loc1_);
         }
      }
      
      public function updateSkillRecommend(param1:Array, param2:Array) : void
      {
         if(m_mcSkillNormal)
         {
            m_mcSkillNormal.updateSkillRecommend(param1,param2);
         }
      }
      
      private function initListener() : void
      {
         m_btnQuickUse.addEventListener("click",onQuickUseEnergy);
      }
      
      private function onQuickUseEnergy(param1:MouseEvent) : void
      {
         StaticModule.energyUseModule.openPanel();
      }
      
      public function refresh() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         var _loc1_:SkillPanelData = SoulSkillControl.getInstance().panelData;
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         SoulModel.getInstance().m_propData = _loc2_.ball;
         if(_loc1_.isOpen)
         {
            if(!this.isPopUp)
            {
               this.show();
            }
            this.resetData(_loc1_);
         }
         else
         {
            this.hide();
         }
      }
      
      override public function show() : void
      {
         var _loc1_:Boolean = !this.isPopUp;
         if(_loc1_)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Skill]));
         }
         super.show();
         if(this.m_loadCompleted)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_GUIDE_OPEN_SKILL_PANEL"));
            checkAndShowArrow();
            if(_loc1_)
            {
               requestSkillRecommend();
            }
         }
      }
      
      private function checkAndShowArrow() : void
      {
         switch(DataSoulPalace.getInstance().fromTask)
         {
            case 1001:
               GradualOpenModule.getInstance().playMovieArrow(303,256);
               break;
            case 19:
               GradualOpenModule.getInstance().playMovieArrow(443,405);
         }
         DataSoulPalace.getInstance().fromTask = -1;
      }
      
      override public function hide() : void
      {
         SoulSkillControl.getInstance().showDownBtn = false;
         SoulSkillControl.getInstance()._fromPanel = 0;
         super.hide();
      }
      
      public function resetData(param1:SkillPanelData) : void
      {
         var _loc3_:int = 0;
         var _loc6_:OneSoulSkill = null;
         var _loc2_:SoulSlotXmlData = null;
         var _loc5_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!_loc5_)
         {
            return;
         }
         if(SoulSkillControl.getInstance()._fromPanel != 0)
         {
            this.m_tabBar.selectIndex = SoulSkillControl.getInstance()._fromPanel;
         }
         m_mcSoulView.update(SoulSkillControl.getInstance().panelData.slot);
         if(param1.hasMask)
         {
            this.m_mcMask.visible = true;
         }
         else
         {
            this.m_mcMask.visible = false;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_enhance.visible = false;
               m_myExp.visible = true;
               break;
            case 1:
               m_enhance.visible = true;
               m_myExp.visible = false;
               m_enhance.update();
         }
         var _loc4_:int = int(_loc5_.ball.itemId);
         _loc3_ = 0;
         while(_loc3_ < m_skillVec.length)
         {
            _loc6_ = m_skillVec[_loc3_];
            if(_loc6_.slotId == 2)
            {
               _loc2_ = GameData.g_soulKeyBox.getValue(_loc5_.ball.itemId);
               if(_loc2_.awakeType == 2)
               {
                  _loc6_.refresh(_loc4_);
               }
               else
               {
                  _loc6_.refresh(_loc4_,_loc5_.ball.awakeLevel >= 0 ? 6 : 5);
               }
            }
            else
            {
               _loc6_.refresh(_loc4_);
            }
            _loc3_++;
         }
         m_mcSkillNormal.resetData(param1);
         m_mcSkillForbidden.resetData(param1);
         m_myExp.number = GameData.me.nowExp;
      }
      
      public function updateComboSkill() : void
      {
         m_mcSkillNormal.updateComboSkillStatus();
      }
      
      override public function windowClose() : void
      {
         SoulSkillControl.getInstance().closePanel();
      }
      
      public function onShowSixSkill() : void
      {
         if(m_mcSkillForbidden != null)
         {
            m_mcSkillForbidden.onSkillMoviePlay();
         }
      }
      
      public function startAnimation() : void
      {
         m_enhance.AnimationStart();
      }
   }
}

