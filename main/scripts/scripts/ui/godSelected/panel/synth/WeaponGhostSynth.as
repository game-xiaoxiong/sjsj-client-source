package ui.godSelected.panel.synth
{
   import cfg.Global;
   import control.TweenControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.godSelected.Send;
   import ui.commonComponent.CommonWindow;
   import ui.godSelected.GodSelectedControl;
   import ui.godSelected.panel.search.WeaponGhostPower;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class WeaponGhostSynth extends CommonWindow
   {
      
      private var m_ghostBag:WeaponGhostSynthBag;
      
      private var m_synthModule:WeaponGhostSynthFunc;
      
      private var m_btnBuy:F_button;
      
      private var m_power:WeaponGhostPower;
      
      private var m_txtMaterial:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_icon:F_absGrid;
      
      public function WeaponGhostSynth()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         resourceName = "WeaponGhostSynth";
         mainViewClass = "SJ_WeaponGhost_Synth";
         m_isNeedUpdate = true;
      }
      
      override protected function abs_initChildrenName() : void
      {
         m_ghostBag = new WeaponGhostSynthBag(m_mainView["fla_mcBag"] as MovieClip);
         m_synthModule = new WeaponGhostSynthFunc(m_mainView["fla_mcSynth"] as MovieClip);
         m_btnBuy = new F_button(m_mainView["fla_btnBuy"] as SimpleButton);
         m_power = new WeaponGhostPower(m_mainView["fla_mcPower"]);
         m_txtMaterial = m_mainView["fla_txtMaterial"];
         m_txtMaterial.text = "0";
         m_btnAdd = m_mainView["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onAdd);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(100004);
         m_icon = new F_absGrid(0,m_mainView["fla_mcIcon"]);
         m_icon.addOrUpdateIcon(_loc1_);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         onUpdateBag(null);
         m_synthModule.refreshAll();
      }
      
      override protected function updateWhenShow() : void
      {
         Send.requestWeaponGhostSearchData();
         updateWhenMainDataChange();
         abs_addInit();
      }
      
      override protected function abs_addInit() : void
      {
         Global.g_LocalEvents.addEventListener("WeaponGhostBagChange",onUpdateBag);
         Global.g_LocalEvents.addEventListener("NOW_EXP_CHANGED",onExpChanged);
         Global.g_LocalEvents.addEventListener("WeaponGhostSearchTimes",onUpdate);
         TweenControl.getInstance().addTween(m_ghostBag);
         TweenControl.getInstance().addTween(m_synthModule);
         m_btnBuy.addEventListener("click",onBuy);
         m_power.addInit();
      }
      
      override protected function abs_removeInit() : void
      {
         Global.g_LocalEvents.removeEventListener("WeaponGhostBagChange",onUpdateBag);
         Global.g_LocalEvents.removeEventListener("NOW_EXP_CHANGED",onExpChanged);
         Global.g_LocalEvents.removeEventListener("WeaponGhostSearchTimes",onUpdate);
         TweenControl.getInstance().removeTween(m_ghostBag);
         TweenControl.getInstance().removeTween(m_synthModule);
         m_btnBuy.removeEventListener("click",onBuy);
         m_power.removeInit();
         m_synthModule.onStopLevelUpMovie();
      }
      
      private function onUpdate(param1:LocalEvent = null) : void
      {
         m_txtMaterial.text = GodSelectedControl.getInstance().m_sand;
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         GodSelectedControl.getInstance().openPanelSearch();
      }
      
      private function onIntro(param1:MouseEvent) : void
      {
         GodSelectedControl.getInstance().openIntroduction(1);
      }
      
      private function onUpdateBag(param1:LocalEvent) : void
      {
         m_ghostBag.refreshAll();
         m_power.updatePower();
      }
      
      private function onExpChanged(param1:LocalEvent) : void
      {
         if(m_synthModule)
         {
            m_synthModule.refreshAll();
         }
      }
      
      public function playLevelUpMovie() : void
      {
         if(m_synthModule)
         {
            m_synthModule.onPlayLevelUpMovie();
         }
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByPropId(100007);
         if(_loc2_)
         {
            _loc3_ = GameData.g_propList.getProp(_loc2_.prop.itemId);
            ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
         }
      }
   }
}

