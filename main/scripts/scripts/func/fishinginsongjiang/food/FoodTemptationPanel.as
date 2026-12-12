package func.fishinginsongjiang.food
{
   import control.practiceTower.PracticeTowerControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class FoodTemptationPanel extends CommonWindow
   {
      
      private var m_btnFishing:F_button;
      
      private var m_btnChowHoundPanel:F_button;
      
      private var m_btnBattle:F_button;
      
      private var m_vecItem:Vector.<FoodTemptationItem>;
      
      public function FoodTemptationPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         tabEnabled = false;
         addResourceArr(["FoodTemptationUI"]);
         mainViewClass = "SJ_FoodTemptation_Main";
         m_barType = 2;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         initListener();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.windowClose();
         removeListener();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnFishing = new F_button(m_mainView["fla_btnFishing"]);
         m_btnChowHoundPanel = new F_button(m_mainView["fla_btnChowHound"]);
         m_btnBattle = new F_button(m_mainView["fla_btnBattle"]);
         m_vecItem = new Vector.<FoodTemptationItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_vecItem.push(new FoodTemptationItem(m_mainView["fla_mcItem" + _loc1_]));
            m_vecItem[_loc1_].initListener(_loc1_);
            _loc1_++;
         }
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function initListener() : void
      {
         m_btnFishing.addEventListener("click",onFishing);
         m_btnChowHoundPanel.addEventListener("click",onChowHound);
         m_btnBattle.addEventListener("click",onBattle);
      }
      
      private function removeListener() : void
      {
         m_btnFishing.removeEventListener("click",onFishing);
         m_btnChowHoundPanel.removeEventListener("click",onChowHound);
         m_btnBattle.removeEventListener("click",onBattle);
      }
      
      private function onFishing(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(111202);
         this.hide();
      }
      
      private function onChowHound(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(160502);
         this.hide();
      }
      
      private function onBattle(param1:MouseEvent) : void
      {
         PracticeTowerControl.getInstance().onOpenJianzhong();
         this.hide();
      }
   }
}

