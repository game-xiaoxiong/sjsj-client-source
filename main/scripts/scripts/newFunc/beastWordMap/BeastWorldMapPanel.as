package newFunc.beastWordMap
{
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureMapPointData;
   import data.Adventure.AdventureModel;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import func.soulChangePanel.SoulChangePanelControl;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import utils.ColorTool;
   import wx.events.ItemClickEvent;
   
   public class BeastWorldMapPanel extends CommonWindow
   {
      
      private static const PONITNUM:int = 7;
      
      private var mapPointVec:Vector.<F_button>;
      
      private var mapLineList:Array;
      
      private var groupList:Array;
      
      private var m_btnTip:SimpleButton;
      
      private var m_btnTipClose:SimpleButton;
      
      private var m_mcTip:MovieClip;
      
      private var openTip:Boolean = false;
      
      private var m_tipPanel1:MovieClip;
      
      private var m_tipPanel2:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnActivity:SimpleButton;
      
      private var _point:AdventureMapPointData;
      
      public function BeastWorldMapPanel()
      {
         super();
         exclusiveType = 1;
         layer = 7;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc4_:F_button = null;
         super.abs_initChildrenName();
         mapPointVec = new Vector.<F_button>();
         mapLineList = [];
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            if(_loc3_ < 7 - 1)
            {
               mapLineList.push(m_mainView["fla_mcBeastMapLine" + _loc3_]);
               mapLineList[_loc3_].gotoAndStop(1);
            }
            mapPointVec.push(new F_button(m_mainView["fla_btnBeastMapPoint" + _loc3_]));
            mapPointVec[_loc3_].addEventListener("click",onMouseClick);
            _loc3_++;
         }
         var _loc1_:MovieClip = m_mainView["fla_btnPanel"] as MovieClip;
         var _loc2_:Array = ["fla_ButtonRank","fla_ButtonSoul","fla_ButtonPackage","fla_ButtonSkill","fla_ButtonMaterial"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = new F_button(_loc1_[_loc2_[_loc3_]] as SimpleButton);
            _loc4_.index = _loc3_ + 1;
            _loc4_.addEventListener("click",onClickButton);
            _loc3_++;
         }
         m_btnTip = m_mainView["fla_btnTip"];
         m_mcTip = m_mainView["fla_mcTip"];
         m_btnTipClose = m_mcTip["fla_btnClose"];
         m_tipPanel1 = m_mcTip["fla_mcTip1"];
         m_tipPanel2 = m_mcTip["fla_mcTip2"];
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mcTip["fla_btntip1"]);
         m_tabBar.pushSimpleBtn(m_mcTip["fla_btntip2"]);
         m_tabBar.selectIndex = 1;
         m_btnActivity = m_mainView["fla_btnActivity"];
         m_btnActivity.addEventListener("click",onActivity);
         m_btnActivity.visible = false;
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_btnTip.addEventListener("click",onClickTip);
         m_btnTipClose.addEventListener("click",onClickTipClose);
         m_mcTip.visible = openTip;
         onItemClick(null);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(this.m_tabBar.selectIndex);
         switch(int(m_tabBar.selectIndex) - 1)
         {
            case 0:
               m_tipPanel1.visible = true;
               m_tipPanel2.visible = false;
               break;
            case 1:
               m_tipPanel1.visible = false;
               m_tipPanel2.visible = true;
         }
      }
      
      private function onActivity(param1:MouseEvent) : void
      {
         BeastWorldControl.getInstance().openActPassPanel();
      }
      
      private function onClickTip(param1:MouseEvent) : void
      {
         openTip = !openTip;
         m_mcTip.visible = openTip;
      }
      
      private function onClickTipClose(param1:MouseEvent) : void
      {
         openTip = false;
         m_mcTip.visible = openTip;
      }
      
      private function onClickButton(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switch(int(_loc2_.index) - 1)
         {
            case 0:
               BeastWorldControl.getInstance().openSpeedRankPanel();
               break;
            case 1:
               SoulChangePanelControl.getInstance().openPanel();
               break;
            case 2:
               StaticModule.BackPackModule.openOrClosePanel();
               break;
            case 3:
               ModuleManager.getInstance().openPanel(StaticModule.name_SkillLearn);
               break;
            case 4:
               KingdomModule.getInstance().openPanel();
               KingdomModule.getInstance().openAnimalCampPanel();
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc4_:AdventureGroup = null;
         var _loc2_:int = 0;
         var _loc5_:SoulSlotData = null;
         var _loc3_:int = mapPointVec.indexOf(F_button(param1.currentTarget));
         if(groupList[_loc3_])
         {
            _loc4_ = AdventureModel.getInstance().getGroupById(groupList[_loc3_]);
            AdventureMapContorl.ADVENTURE_MAP_TYPE = 6;
            _loc2_ = int(SoulModel.getInstance().getCurSoulId());
            _loc5_ = SoulModel.getInstance().getSoul(_loc2_);
            if(_loc5_.ball.beastId == 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂未携带天命兽");
               return;
            }
            if(_loc5_.ball.soulBallLv != 100)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂天命兽未激活");
               return;
            }
            AdventureMapContorl.getInstance().openToOneGroup(_loc4_,-1,1);
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请先通关上一个图点的副本");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BeastWorld";
         mainViewClass = "BeastWorldPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc2_:AdventureMapPointData = null;
         if(!m_mainView)
         {
            return;
         }
         groupList = [];
         var _loc1_:Array = AdventureModel.getInstance().getBeastMapPointList();
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.id != 1 && (AdventureModel.getInstance().checkBeastPointStatus(_loc2_.id) == 4 || AdventureModel.getInstance().checkBeastPointStatus(_loc2_.id) == 3 || _loc2_.groupId == 0))
            {
               if(_loc2_.id > 1 && _loc2_.id < 8)
               {
                  mapLineList[_loc2_.id - 2].gotoAndStop(1);
               }
               (mapPointVec[_loc2_.id - 1] as F_button).getSelf().filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               if(_loc2_.id > 1 && _loc2_.id < 8)
               {
                  mapLineList[_loc2_.id - 2].gotoAndStop(2);
               }
               (mapPointVec[_loc2_.id - 1] as F_button).getSelf().filters = null;
               groupList.push(_loc2_.groupId);
            }
         }
      }
   }
}

