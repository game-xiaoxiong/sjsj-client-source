package ui.soul.rebirth.lottery
{
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import ui.commonComponent.CommonWindow;
   import ui.soul.SoulControl;
   import uiComponent.button.F_button;
   import utils.DisplayObjectUtils;
   
   public class SoulSealLotteryPanel extends CommonWindow
   {
      
      public static const SOUL_SEAL_PANEL_LOTTERY:int = 1;
      
      public static const SOUL_SEAL_PANEL_EXCHANGE:int = 2;
      
      public static const SOUL_SEAL_PANEL_WING:int = 3;
      
      public static const SOUL_SEAL_PANEL_SCORE:int = 4;
      
      private var m_iTab:int;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_vecAction:Vector.<Object>;
      
      private var m_sealLottery:SoulSealLottery;
      
      private var m_sealExchange:SoulSealExchange;
      
      private var m_wingExchange:SoulSealWingExchange;
      
      private var m_scoreExchange:SoulSealScoreExchange;
      
      private var m_kBackpack:SoulSealBackpackPanel;
      
      public function SoulSealLotteryPanel()
      {
         super();
         m_iTab = 1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         this.x = 186;
         this.y = -12;
         m_sealLottery = new SoulSealLottery(m_mainView["fla_mcLottery"]);
         m_sealExchange = new SoulSealExchange(m_mainView["fla_mcSealExchange"]);
         m_wingExchange = new SoulSealWingExchange(m_mainView["fla_mcWingExchange"]);
         m_scoreExchange = new SoulSealScoreExchange(m_mainView["fla_mcScoreExchange"]);
         m_kBackpack = new SoulSealBackpackPanel(m_mainView["fla_mcPack"],this);
         m_vecTabBtn = new Vector.<F_button>();
         m_vecTabBtn.push(new F_button(m_mainView["fla_btn1"]));
         m_vecTabBtn.push(new F_button(m_mainView["fla_btn2"]));
         m_vecTabBtn.push(new F_button(m_mainView["fla_btn3"]));
         m_vecTabBtn.push(new F_button(m_mainView["fla_btn4"]));
         RegisterEvent();
         m_vecAction = new Vector.<Object>();
         m_vecAction.push(m_sealLottery);
         m_vecAction.push(m_sealExchange);
         m_vecAction.push(m_wingExchange);
         m_vecAction.push(m_scoreExchange);
      }
      
      public function get wingExchange() : SoulSealWingExchange
      {
         return m_wingExchange;
      }
      
      public function get scoreExchange() : SoulSealScoreExchange
      {
         return m_scoreExchange;
      }
      
      public function get exchange() : SoulSealExchange
      {
         return m_sealExchange;
      }
      
      public function get sealLottery() : SoulSealLottery
      {
         return m_sealLottery;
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
         resourceName = "SoulSealLotteryPanel";
         mainViewClass = "SoulSealLottery_Main";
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
         SwitchTab(m_iTab);
      }
      
      public function refresh() : void
      {
         updateSealMaterial();
      }
      
      public function updateSealMaterial() : void
      {
         m_kBackpack.Update();
      }
      
      public function SwitchTab(param1:int) : void
      {
         SoulControl.getInstance().delayUpdate = false;
         for each(var _loc2_:Object in m_vecAction)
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
         Update();
      }
      
      public function Update() : void
      {
         switch(m_iTab - 1)
         {
            case 0:
               Send.sendSoulSealData();
               m_sealLottery.Update();
               break;
            case 1:
               m_sealExchange.Update();
               break;
            case 2:
               m_wingExchange.Update();
               break;
            case 3:
               m_scoreExchange.Update();
         }
      }
      
      public function getTab() : int
      {
         return m_iTab;
      }
      
      public function set tab(param1:int) : void
      {
         m_iTab = param1;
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

