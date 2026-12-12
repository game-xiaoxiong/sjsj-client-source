package func.nation
{
   import cfg.Global;
   import control.AchieveControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.BarracksModule;
   import func.kingdom.data.KingdomDataControl;
   import func.nation.invest.NationInvestControl;
   import func.specialReward.SpecialRewardControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class UnitedNationsPanel extends F_window
   {
      
      private var m_tabbar2:F_tabBar;
      
      private var m_tabbar1:F_tabBar;
      
      private var m_curPage:int;
      
      private var m_showPage:int;
      
      private var m_canChange:Boolean;
      
      private var m_changeNation:F_button;
      
      private var m_nationFlag:MovieClip;
      
      private var m_level:MovieClip;
      
      private var m_expBar:MovieClip;
      
      private var m_expBarColor:MovieClip;
      
      private var m_expTxt:F_label;
      
      private var m_limitBtn:Vector.<MovieClip>;
      
      private var m_fromWhere:int;
      
      private var m_achivementBtn:SimpleButton;
      
      private var m_nationsUnion:UnitedNationsUnion;
      
      private var m_nationsBuild:UnitedNationsBuild;
      
      private var m_nationsReputation:UnitedNationsReputation;
      
      private var m_nationsHall:UnitedNationsHall;
      
      private var m_nationsGodCamp:UnitedNationsGodCamp;
      
      private var m_nationsInfo:UnitedNationsInfo;
      
      private var m_tabbarVec:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public function UnitedNationsPanel()
      {
         super();
      }
      
      public function get fromWhere() : int
      {
         return m_fromWhere;
      }
      
      public function set fromWhere(param1:int) : void
      {
         m_fromWhere = param1;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         moveable = false;
         m_resourceList = ["UnitedNationsRes"];
      }
      
      override public function show() : void
      {
         var _loc1_:int = 0;
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         this.refresh();
         if(m_tabbar2 && m_tabbar1)
         {
            _loc1_ = m_showPage % 100;
            switch(m_fromWhere - 1)
            {
               case 0:
                  m_tabbar1.selectIndex = _loc1_ == 0 ? 1 : _loc1_;
                  break;
               case 1:
                  m_tabbar2.selectIndex = _loc1_ == 0 ? 1 : _loc1_;
            }
         }
         refreshPage(0,true);
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override public function windowClose() : void
      {
         hideAllSubPanel();
         super.windowClose();
      }
      
      private function hideAllSubPanel() : void
      {
         this.m_nationsUnion.visible = false;
         this.m_nationsBuild.visible = false;
         this.m_nationsReputation.visible = false;
         this.m_nationsHall.visible = false;
         this.m_nationsGodCamp.visible = false;
         this.m_nationsInfo.visible = false;
         NationInvestControl.getInstance().closePanel();
      }
      
      private function initTabbar() : void
      {
         m_tabbar2 = new F_tabBar();
         m_tabbar2.buttons;
         m_tabbar2.isCheckSameBtn = false;
         m_tabbar2.pushSimpleBtn(m_mainView["fla_mcFuncBtns2"]["fla_btnHall"] as SimpleButton);
         m_tabbar2.pushSimpleBtn(m_mainView["fla_mcFuncBtns2"]["fla_btnBuild"] as SimpleButton);
         m_tabbar2.pushSimpleBtn(m_mainView["fla_mcFuncBtns2"]["fla_btnReputation"] as SimpleButton);
         m_tabbar2.addEventListener("itemClick",onTabClick2);
         m_tabbar1 = new F_tabBar();
         m_tabbar1.isCheckSameBtn = false;
         m_tabbar1.pushSimpleBtn(m_mainView["fla_mcFuncBtns1"]["fla_btnInfo"] as SimpleButton);
         m_tabbar1.pushSimpleBtn(m_mainView["fla_mcFuncBtns1"]["fla_btnUnion"] as SimpleButton);
         m_tabbar1.pushSimpleBtn(m_mainView["fla_mcFuncBtns1"]["fla_btnInvest"] as SimpleButton);
         m_tabbar1.pushSimpleBtn(m_mainView["fla_mcFuncBtns1"]["fla_btnTalent"] as SimpleButton);
         m_tabbar1.addEventListener("itemClick",onTabClick1);
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_UnitedNations_Res") as MovieClip;
         m_mainView.x = 30;
         m_mainView.y = 10;
         m_limitBtn = new Vector.<MovieClip>();
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            m_tabbarVec.push(m_mainView["fla_mcFuncBtns" + _loc2_]);
            m_limitBtn.push(m_mainView["fla_limit" + _loc2_]);
            _loc2_++;
         }
         m_changeNation = new F_button(m_mainView["fla_mcNationInfo"]["fla_btnChange"] as SimpleButton);
         m_changeNation.addEventListener("click",onChangeNation);
         m_nationFlag = m_mainView["fla_mcNationInfo"]["fla_mcNationFlag"] as MovieClip;
         m_nationFlag.gotoAndStop(1);
         m_level = m_mainView["fla_mcNationInfo"]["fla_mcReputationLevel"] as MovieClip;
         m_level.gotoAndStop(1);
         m_expBar = m_mainView["fla_mcNationInfo"]["fla_mcExpBar"] as MovieClip;
         m_expBar.gotoAndStop(1);
         m_expBarColor = m_mainView["fla_mcNationInfo"]["fla_mcExpBar"]["fla_mcBarColor"] as MovieClip;
         m_expBarColor.gotoAndStop(1);
         m_expTxt = new F_label(m_mainView["fla_mcNationInfo"]["fla_txtExp"] as TextField);
         m_expTxt.bold = true;
         initTabbar();
         m_nationsUnion = new UnitedNationsUnion(m_mainView["fla_mcUnitedNations"] as MovieClip);
         m_nationsBuild = new UnitedNationsBuild(m_mainView["fla_mcBuildNations"] as MovieClip);
         m_nationsReputation = new UnitedNationsReputation(m_mainView["fla_mcNationReputation"] as MovieClip);
         m_nationsHall = new UnitedNationsHall(m_mainView["fla_mcNationHall"] as MovieClip);
         m_nationsGodCamp = new UnitedNationsGodCamp(m_mainView["fla_mcNationTalent"] as MovieClip,this);
         m_nationsInfo = new UnitedNationsInfo(m_mainView["fla_mcNationInfoPanel"],this,101);
         super.createChildren();
         Global.g_CatchItemModule.pushObjectOnContainer(2,1,m_mainView,69,152,-1,this);
         this.refresh();
         if(m_tabbar2 && m_tabbar1)
         {
            _loc1_ = m_showPage % 100;
            switch(m_fromWhere - 1)
            {
               case 0:
                  m_tabbar1.selectIndex = _loc1_ == 0 ? 1 : _loc1_;
                  break;
               case 1:
                  m_tabbar2.selectIndex = _loc1_ == 0 ? 1 : _loc1_;
            }
         }
      }
      
      private function initAchivementBtn() : void
      {
         this.m_achivementBtn = Global.g_ResourcesManager.getResForDisObj("SJ_TopAchievement_Btn") as SimpleButton;
         this.m_mainView.addChild(this.m_achivementBtn);
         this.m_achivementBtn.x = 610;
         this.m_achivementBtn.y = 10;
         this.m_achivementBtn.addEventListener("click",onAchivementBtnClicked);
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
         this.m_mainView.addChild(_loc1_);
         _loc1_.x = 640;
         _loc1_.y = 10;
         SpecialRewardControl.getInstance().pushMovieClip(_loc1_,5);
      }
      
      private function onAchivementBtnClicked(param1:MouseEvent) : void
      {
         this.hide();
         AchieveControl.getInstance().openPanel();
      }
      
      private function onChangeNation(param1:MouseEvent) : void
      {
         this.hide();
         if(!m_canChange)
         {
            PromptControl.getInstance().autoDestroyText("亲，一周之内只能换一次国家哦");
            return;
         }
         UnitedNationsModule.getInstance().openChoosePanel();
      }
      
      private function onTabClick2(param1:ItemClickEvent = null) : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_showPage = param1.index;
         this.refreshPage();
      }
      
      private function onTabClick1(param1:ItemClickEvent = null) : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_showPage = 100 + param1.index;
         this.refreshPage();
      }
      
      public function refresh(param1:int = 0) : void
      {
         var _loc3_:int = 0;
         if(!m_loadCompleted)
         {
            return;
         }
         this.refreshPanel(param1);
         this.refreshPage(param1);
         var _loc2_:int = KingdomDataControl.getInstance().getBuildingData(1).level;
         _loc3_ = 0;
         while(_loc3_ < m_tabbar2.buttons.length)
         {
            if(_loc2_ < KingdomDataControl.getNationLimitLevel(2,_loc3_ + 1))
            {
               m_tabbar2.buttons[_loc3_].visible = false;
            }
            else
            {
               m_tabbar2.buttons[_loc3_].visible = true;
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_tabbar1.buttons.length)
         {
            if(_loc2_ < KingdomDataControl.getNationLimitLevel(1,_loc3_ + 1))
            {
               m_tabbar1.buttons[_loc3_].visible = false;
            }
            else
            {
               m_tabbar1.buttons[_loc3_].visible = true;
            }
            _loc3_++;
         }
         var _loc4_:SimpleButton = m_mainView["fla_mcFuncBtns1"]["fla_btnInvest"] as SimpleButton;
         _loc4_.visible = false;
         _loc4_.enabled = false;
      }
      
      private function refreshPanel(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(UnitedNationsModule.getInstance().priData[1]);
         m_nationFlag.gotoAndStop(_loc3_);
         this.exp = UnitedNationsModule.getInstance().reputation[_loc3_];
         m_canChange = checkChangeNation();
         _loc2_ = 0;
         while(_loc2_ < m_tabbarVec.length)
         {
            m_tabbarVec[_loc2_].visible = false;
            m_limitBtn[_loc2_].visible = false;
            _loc2_++;
         }
         m_tabbarVec[m_fromWhere - 1].visible = true;
         m_limitBtn[m_fromWhere - 1].visible = true;
         (m_mainView["fla_mcPanelTittle"] as MovieClip).gotoAndStop(m_fromWhere);
      }
      
      private function set exp(param1:int) : void
      {
         if(param1 < UnitedNationsXMLData.getInstance().minExp)
         {
            param1 = UnitedNationsXMLData.getInstance().minExp;
         }
         else if(param1 > UnitedNationsXMLData.getInstance().maxExp)
         {
            param1 = UnitedNationsXMLData.getInstance().maxExp;
         }
         var _loc2_:Object = UnitedNationsXMLData.getInstance().getLevelByExp(param1);
         m_level.gotoAndStop(_loc2_["level"]);
         m_expBarColor.gotoAndStop(_loc2_["level"]);
         var _loc5_:int = int(_loc2_["minExp"]);
         var _loc3_:int = int(_loc2_["maxExp"]);
         var _loc4_:int = _loc3_ - _loc5_;
         param1 -= _loc5_;
         m_expBar.gotoAndStop(int(param1 / _loc4_ * 100));
         m_expTxt.text = param1 + "/" + _loc4_;
      }
      
      private function checkChangeNation() : Boolean
      {
         return true;
      }
      
      private function refreshPage(param1:int = 0, param2:Boolean = false) : void
      {
         this.refreshActivity(param1);
         if(m_showPage == m_curPage && param2 == false)
         {
            return;
         }
         if(m_showPage == 104)
         {
            BarracksModule.getInstance().requestBarracksRemoteFromOther();
         }
         m_curPage = m_showPage;
         hideAllSubPanel();
         switch(m_showPage)
         {
            case 102:
               this.m_nationsUnion.visible = true;
               break;
            case 2:
               this.m_nationsBuild.visible = true;
               break;
            case 3:
               this.m_nationsReputation.visible = true;
               break;
            case 1:
               this.m_nationsHall.visible = true;
               break;
            case 104:
               this.m_nationsGodCamp.visible = true;
               break;
            case 101:
               m_nationsInfo.abs_update();
               this.m_nationsInfo.visible = true;
               break;
            case 103:
               NationInvestControl.getInstance().openPanel();
         }
      }
      
      private function refreshActivity(param1:int = 0) : void
      {
         switch(m_showPage)
         {
            case 102:
               m_nationsUnion.refresh(param1);
               break;
            case 2:
            case 6:
               m_nationsBuild.refresh(param1);
               break;
            case 3:
               m_nationsReputation.refresh(param1);
               break;
            case 1:
               m_nationsHall.refresh(param1);
               break;
            case 104:
               m_nationsGodCamp.abs_update();
         }
      }
      
      override protected function windown_mouseDownHandler(param1:MouseEvent) : void
      {
      }
      
      public function set index(param1:int) : void
      {
         m_showPage = param1;
      }
   }
}

