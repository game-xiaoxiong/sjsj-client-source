package ui.soul.soulInfo.weaponSoul
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulTreasureBaseXmlData;
   import data.soul.SoulTreasureTransXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonMouseZoom;
   import ui.commonComponent.CommonWindow;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.SoulTreasureBackpackPanel;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.SoulTreasureGodTreasurePanle;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.SoulTreasureMakePanel;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.SoulTreasureSearchPanel;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.SoulTreasureSmeltPanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import utils.DisplayObjectUtils;
   
   public class SoulTreasurePanel extends CommonWindow
   {
      
      public static const SOUL_TREASURE_PANEL_SEARCH:int = 1;
      
      public static const SOUL_TREASURE_PANEL_SMELT:int = 2;
      
      public static const SOUL_TREASURE_PANEL_MAKE:int = 3;
      
      public static const SOUL_TREASURE_PANEL_GOD_TREASURE:int = 4;
      
      private var m_vecAction:Vector.<F_displayPlugin>;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_kSearch:SoulTreasureSearchPanel;
      
      private var m_kSmelt:SoulTreasureSmeltPanel;
      
      private var m_kMake:SoulTreasureMakePanel;
      
      private var m_kGodTreasure:SoulTreasureGodTreasurePanle;
      
      private var m_kBackpack:SoulTreasureBackpackPanel;
      
      private var m_btnSort:SimpleButton;
      
      private var m_curLock:CommonMouseZoom;
      
      private var m_mcLockCur:MovieClip;
      
      private var m_iTab:int;
      
      private var m_iBackpackType:int;
      
      public function SoulTreasurePanel()
      {
         super();
         m_iBackpackType = 0;
         m_iTab = 1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_kSearch = new SoulTreasureSearchPanel(m_mainView["fla_mcSearch"],this);
         m_kSmelt = new SoulTreasureSmeltPanel(m_mainView["fla_mcSmelt"],this);
         m_kMake = new SoulTreasureMakePanel(m_mainView["fla_mcMake"],this);
         m_kGodTreasure = new SoulTreasureGodTreasurePanle(m_mainView["fla_mcGodTreasure"],this);
         m_kBackpack = new SoulTreasureBackpackPanel(m_mainView,this);
         m_vecTabBtn = new Vector.<F_button>();
         m_vecTabBtn.push(new F_button(m_mainView["fla_btnSearch"]));
         m_vecTabBtn.push(new F_button(m_mainView["fla_btnSmelt"]));
         m_vecTabBtn.push(new F_button(m_mainView["fla_btnMake"]));
         m_vecTabBtn.push(new F_button(m_mainView["fla_btnGodTreasure"]));
         m_vecAction = new Vector.<F_displayPlugin>();
         m_vecAction.push(m_kSearch);
         m_vecAction.push(m_kSmelt);
         m_vecAction.push(m_kMake);
         m_vecAction.push(m_kGodTreasure);
         m_btnSort = m_mainView["fla_btnSort"];
         RegisterEvent();
         m_mcLockCur = Global.g_ResourcesManager.getResForDisObj("SoulTreasure_Lock") as MovieClip;
         m_curLock = new CommonMouseZoom(m_mainView,m_mcLockCur,false);
         m_curLock.showCursor(false);
      }
      
      private function RegisterEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_vecTabBtn.length)
         {
            m_vecTabBtn[_loc1_].index = _loc1_ + 1;
            m_vecTabBtn[_loc1_].addEventListener("click",OnBtnTabClicked);
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulTreasure";
         mainViewClass = "SoulTreasure_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         DisplayObjectUtils.stopMovieClip(m_mainView);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_mainView.x = 100;
         m_mainView.y = 20;
         SwitchTab(1);
      }
      
      public function SwitchTab(param1:int) : void
      {
         for each(var _loc2_:F_displayPlugin in m_vecAction)
         {
            _loc2_.visible = false;
         }
         for each(var _loc3_:F_button in m_vecTabBtn)
         {
            _loc3_.selected = false;
         }
         m_iTab = param1;
         m_vecAction[m_iTab - 1].visible = true;
         m_vecTabBtn[m_iTab - 1].selected = true;
         m_kBackpack.SwatchStatus(m_iTab);
         if(m_iTab != 2)
         {
            m_iBackpackType = 0;
         }
         Update();
      }
      
      public function SelectedItem(param1:String) : void
      {
         m_kBackpack.SelectedByUid(param1);
      }
      
      public function UnSelectedItem(param1:String) : void
      {
         m_kBackpack.UnSelectedByUid(param1);
      }
      
      public function set backpackType(param1:int) : void
      {
         m_iBackpackType = param1;
         m_kBackpack.Update();
         if(m_iBackpackType == 1)
         {
            m_curLock.showCursor(true);
         }
         else
         {
            m_curLock.showCursor(false);
         }
      }
      
      public function get backpackType() : int
      {
         return m_iBackpackType;
      }
      
      public function clickedProp(param1:PropBaseData) : Boolean
      {
         var _loc4_:SoulTreasureBaseXmlData = null;
         var _loc2_:SoulTreasureTransXmlData = null;
         var _loc3_:Boolean = false;
         switch(m_iTab - 2)
         {
            case 0:
               _loc4_ = SoulModel.getInstance().getSoulTreasureBase().getValue(param1.itemId);
               if(_loc4_.Quality <= 5)
               {
                  _loc3_ = m_kSmelt.AddMaterial(param1);
               }
               break;
            case 1:
               _loc4_ = SoulModel.getInstance().getSoulTreasureBase().getValue(param1.itemId);
               _loc2_ = SoulModel.getInstance().getSoulTreasureTrans().getValue(param1.treasureLevel);
               if(_loc2_.getLevelUp(_loc4_.Quality) != 0 && SoulModel.getInstance().getSoulTreasureTrans().getValue(param1.treasureLevel + 1) != null)
               {
                  _loc3_ = m_kMake.AddMake(param1);
               }
               break;
            case 2:
               _loc3_ = m_kGodTreasure.setFromItem(param1);
         }
         return _loc3_;
      }
      
      public function Update() : void
      {
         switch(m_iTab - 1)
         {
            case 0:
               m_kSearch.Update();
               break;
            case 1:
               m_kSmelt.Update();
               break;
            case 2:
               m_kMake.Update();
               break;
            case 3:
               m_kGodTreasure.Update();
         }
         m_kBackpack.Update();
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         SwitchTab(_loc2_.index);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(m_kBackpack)
         {
            m_kBackpack.visible = param1;
         }
      }
   }
}

