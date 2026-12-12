package func.orbment.skill
{
   import cfg.Global;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class OrbmentSkillPanel extends F_window
   {
      
      private static const SKILL_LEN:int = 6;
      
      private var m_mcSkillVec:Vector.<OneSkillItem>;
      
      private var m_btnAll:SimpleButton;
      
      private var m_stoneKindTab:F_tabBar;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_maxPage:int;
      
      private var m_currentPage:int;
      
      private var m_currentShowType:int;
      
      private var m_btnSkillView:F_button;
      
      private var m_btnLearnedSkill:F_button;
      
      public function OrbmentSkillPanel(param1:MovieClip = null)
      {
         super();
         this.hasMask = true;
         this.m_barType = 2;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_resourceList = ["OrbmentSynth"];
      }
      
      override protected function createChildren() : void
      {
         this.initName();
         super.createChildren();
         if(this.isPopUp)
         {
            this.refresh();
         }
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_OrbmentSkillPanel_Mc") as MovieClip;
         m_mcSkillVec = new Vector.<OneSkillItem>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_mcSkillVec.push(new OneSkillItem(m_mainView["fla_mcSkill" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnAll = m_mainView["fla_btnAll"] as SimpleButton;
         m_stoneKindTab = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_stoneKindTab.pushSimpleBtn(m_mainView["fla_btnStoneKind" + _loc1_] as SimpleButton);
            _loc1_++;
         }
         m_btnSkillView = new F_button(m_mainView["fla_btnSkillView"]);
         m_btnLearnedSkill = new F_button(m_mainView["fla_btnLearnedSkill"]);
         m_btnPageDown = m_mainView["fla_btnPageDown"] as SimpleButton;
         m_btnPageUp = m_mainView["fla_btnPageUp"] as SimpleButton;
         m_textPage = new F_label(m_mainView["fla_textPage"] as TextField);
         this.initListener();
      }
      
      private function initListener() : void
      {
         this.m_stoneKindTab.addEventListener("itemClick",onItemClick);
         this.m_btnAll.addEventListener("click",onAllClick);
         m_btnSkillView.addEventListener("click",onViewClick);
         m_btnLearnedSkill.addEventListener("click",onAllClick);
         this.m_btnPageDown.addEventListener("click",onPageDown);
         this.m_btnPageUp.addEventListener("click",onPageUp);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         m_currentShowType = param1.index;
         this.m_currentPage = 1;
         this.refresh();
      }
      
      private function onAllClick(param1:MouseEvent) : void
      {
         this.m_currentShowType = 0;
         this.m_currentPage = 1;
         this.refresh();
      }
      
      private function onViewClick(param1:MouseEvent) : void
      {
         this.m_currentShowType = 8;
         this.m_currentPage = 1;
         this.refresh();
      }
      
      public function onPageDown(param1:MouseEvent) : void
      {
         if(this.m_currentPage > 1)
         {
            this.m_currentPage--;
         }
         this.refresh();
      }
      
      public function onPageUp(param1:MouseEvent) : void
      {
         if(this.m_currentPage != this.m_maxPage)
         {
            this.m_currentPage++;
         }
         this.refresh();
      }
      
      override public function show() : void
      {
         this.m_currentShowType = 0;
         super.show();
      }
      
      public function resetSkillData(param1:SoulSlotData) : void
      {
         var _loc5_:int = 0;
         var _loc2_:OneOrbmentSkill = null;
         OrbmentModule.getInstance().currentEquipSkill = param1.ball.orbmentSkill;
         var _loc3_:Array = param1.ball.lineCountArr;
         var _loc4_:Array = OrbmentSkillConfig.getInstance().canShowSkill(_loc3_);
         var _loc6_:Array = [];
         _loc6_[0] = _loc4_;
         _loc5_ = 1;
         while(_loc5_ <= 7)
         {
            _loc6_[_loc5_] = [];
            _loc5_++;
         }
         for each(_loc2_ in _loc4_)
         {
            (_loc6_[_loc2_.color] as Array).push(_loc2_);
         }
         OrbmentModule.getInstance().setCanShowSkillArr(_loc6_);
         this.refresh();
      }
      
      private function refresh() : void
      {
         var _loc2_:Array = null;
         var _loc1_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(!this.isPopUp)
         {
            return;
         }
         if(this.m_currentShowType <= 7)
         {
            _loc2_ = OrbmentModule.getInstance().currentSkillArr[this.m_currentShowType];
            if(this.m_currentShowType == 0)
            {
               this.m_stoneKindTab.clearSelectItem();
            }
            this.m_btnLearnedSkill.visible = false;
            this.m_btnSkillView.visible = true;
         }
         else
         {
            this.m_btnLearnedSkill.visible = true;
            this.m_btnSkillView.visible = false;
            this.m_stoneKindTab.clearSelectItem();
            _loc2_ = OrbmentSkillConfig.getInstance().getSkillViewArr();
         }
         this.m_maxPage = (_loc2_.length + 6 - 1) / 6;
         if(this.m_maxPage == 0)
         {
            this.m_maxPage = 1;
         }
         if(this.m_currentPage > this.m_maxPage)
         {
            this.m_currentPage = this.m_maxPage;
         }
         if(this.m_currentPage <= 0)
         {
            this.m_currentPage = 1;
         }
         this.m_textPage.text = this.m_currentPage + "/" + this.m_maxPage;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            this.m_mcSkillVec[_loc1_].resetData(_loc2_[(this.m_currentPage - 1) * 6 + _loc1_],m_currentShowType);
            _loc1_++;
         }
      }
   }
}

