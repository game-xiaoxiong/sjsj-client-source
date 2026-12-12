package newFunc.thousandTower
{
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.teamHall.TeamHallControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class WeekAdventurePanel extends CommonWindow
   {
      
      private var m_mcMonster:MovieClip;
      
      private var m_txtDesc:F_label;
      
      private var m_btnStart:SimpleButton;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_txtCountVec:Vector.<F_label>;
      
      private var m_btnVec:Vector.<F_button>;
      
      private var m_tabIndex:int = -1;
      
      private var m_advData:AdventureData;
      
      private var m_tip:F_itemTip;
      
      private var m_btnHelp:SimpleButton;
      
      public function WeekAdventurePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         this.m_mainView.x = 76;
         m_mcMonster = this.m_mainView["fla_mcMonster"];
         m_mcMonster.gotoAndStop(1);
         m_txtDesc = new F_label(this.m_mainView["fla_txtDesc"]);
         m_btnStart = this.m_mainView["fla_btnStart"] as SimpleButton;
         m_btnStart.addEventListener("click",onStartClick);
         m_rewardVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_rewardVec.push(new F_absGrid(_loc1_,this.m_mainView["fla_mcGrid" + _loc1_]));
            _loc1_++;
         }
         m_txtCountVec = new Vector.<F_label>();
         m_btnVec = new Vector.<F_button>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_btnVec.push(new F_button(this.m_mainView["fla_mcAdventure" + _loc2_]["fla_btnAdventure"]));
            m_btnVec[_loc2_].index = _loc2_;
            m_btnVec[_loc2_].addEventListener("click",OnBtnClicked);
            m_txtCountVec.push(new F_label(this.m_mainView["fla_mcAdventure" + _loc2_]["fla_txtCount"]));
            _loc2_++;
         }
         m_btnHelp = this.m_mainView["fla_btnHelp"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 320;
         this.m_tip.tipContent = "1、堕落树妖每天可讨伐2次，每天0点刷新\n\n2、冰龙之灾每周可讨伐2次，每周五0点刷新";
         switchTab(0);
         updatePanel();
      }
      
      private function OnBtnClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_tabIndex != _loc2_.index)
         {
            switchTab(_loc2_.index);
         }
      }
      
      public function switchTab(param1:int) : void
      {
         if(this.m_mainView)
         {
            for each(var _loc2_:F_button in m_btnVec)
            {
               _loc2_.selected = false;
            }
            if(this.m_tabIndex != param1)
            {
               this.m_tabIndex = param1;
               if(this.m_tabIndex > 1)
               {
                  this.m_mcMonster.gotoAndStop(2);
                  this.m_txtDesc.text = "瘟疫的散播者，堕落的源头。战斗时要注意腐化层数，树妖会将被腐化侵蚀过深的敌人变成自身的养分";
               }
               else
               {
                  this.m_mcMonster.gotoAndStop(1);
                  this.m_txtDesc.text = "北境之地的远古守护者—冰龙王，如今已深陷黑暗成为毁灭的根源。要小心它的冰息，必要时可利用它的冰冻陷阱让自身免疫极寒之雨";
               }
               selectAdventure();
            }
            m_btnVec[this.m_tabIndex].selected = true;
         }
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         if(!this.m_advData)
         {
            PromptControl.getInstance().autoDestroyText("当前副本不存在");
            return;
         }
         if(AdventureModel.getInstance().getLeaveEnterTime(this.m_advData.id) == 0)
         {
            PromptControl.getInstance().autoDestroyText("剩余挑战次数不足");
            return;
         }
         TeamHallControl.getInstance().openTeamHall(this.m_advData.id);
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeekAdventure";
         mainViewClass = "SJ_WeekAdventure_Main";
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function show() : void
      {
         super.show();
         if(this.m_tabIndex >= 0)
         {
            switchTab(this.m_tabIndex);
         }
         updatePanel();
      }
      
      private function selectAdventure() : void
      {
         var _loc1_:PropBaseData = null;
         var _loc2_:int = 0;
         this.m_advData = AdventureModel.getInstance().getDataById(WeekAdventureControl.WEEK_ADVENTURE_ID[this.m_tabIndex]);
         if(this.m_advData)
         {
            _loc2_ = 0;
            while(_loc2_ < this.m_rewardVec.length)
            {
               if(this.m_advData.itemList[_loc2_])
               {
                  this.m_rewardVec[_loc2_].visible = true;
                  _loc1_ = GameData.g_propList.getProp(this.m_advData.itemList[_loc2_]);
                  if(_loc1_)
                  {
                     this.m_rewardVec[_loc2_].addOrUpdateIcon(_loc1_);
                  }
               }
               else
               {
                  this.m_rewardVec[_loc2_].visible = false;
               }
               _loc2_++;
            }
         }
      }
      
      public function updatePanel() : void
      {
         var _loc1_:AdventureData = null;
         var _loc2_:int = 0;
         if(this.m_mainView)
         {
            _loc2_ = 0;
            while(_loc2_ < this.m_txtCountVec.length)
            {
               _loc1_ = AdventureModel.getInstance().getDataById(WeekAdventureControl.WEEK_ADVENTURE_ID[_loc2_]);
               if(_loc1_)
               {
                  this.m_txtCountVec[_loc2_].text = AdventureModel.getInstance().getLeaveEnterTime(_loc1_.id) + "/" + AdventureModel.getInstance().getLimitCount(_loc1_.id);
               }
               _loc2_++;
            }
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
   }
}

