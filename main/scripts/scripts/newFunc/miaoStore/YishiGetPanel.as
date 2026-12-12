package newFunc.miaoStore
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import func.mallActivity.MallMainViewControl;
   import func.sportGameThird.protocal.SportSend;
   import newFunc.dessertIsland.DessertIslandControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class YishiGetPanel extends CommonWindow
   {
      
      private var rewardList:Vector.<F_button>;
      
      private var m_content:MovieClip;
      
      private var m_btnClose:F_button;
      
      public function YishiGetPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         rewardList = new Vector.<F_button>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            rewardList.push(new F_button(m_content["fla_btnGo" + (_loc1_ + 1)]));
            rewardList[_loc1_].addEventListener("click",onItem);
            _loc1_++;
         }
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onBtnCloseClicked);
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
      }
      
      private function onItem(param1:MouseEvent) : void
      {
         var _loc2_:int = rewardList.indexOf(F_button(param1.currentTarget));
         switch(_loc2_)
         {
            case 0:
               FishingInSongJiangControll.instance.showFishingPanel();
               break;
            case 1:
               SportSend.request_chest_pass_enter();
               hide();
               break;
            case 2:
               AdventureMapContorl.getInstance().openToPass(180302);
               DessertIslandControl.getInstance().closeMiaoPanel();
               DessertIslandControl.getInstance().closePanel();
               break;
            case 3:
               MallMainViewControl.getInstance().openMallMainView();
         }
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
   }
}

