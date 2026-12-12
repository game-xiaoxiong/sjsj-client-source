package func.soulStarSplendor
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import ui.soul.SoulControl;
   import utils.DisplayObjectUtils;
   
   public class SoulStarSplendorPanel extends CommonWindow
   {
      
      private var m_soulStarLottery:SoulStarSplendorLottery;
      
      private var m_kBackpack:SoulStarSplendorBackPack;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnBuy:SimpleButton;
      
      public function SoulStarSplendorPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_soulStarLottery = new SoulStarSplendorLottery(m_mainView["fla_mcLottery"]);
         m_kBackpack = new SoulStarSplendorBackPack(m_mainView["fla_mcPack"],this);
         m_btnGo = m_mainView["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_btnBuy = m_mainView["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuy);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(181082);
         this.hide();
         if(SoulStarSplendorControl.getInstance().openFrom)
         {
            MallMainViewControl.getInstance().closeMallMainView();
         }
         else
         {
            SoulControl.getInstance().closePanel();
         }
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataById(521000);
         var _loc3_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulStarSplendor";
         mainViewClass = "SoulStarSplendorPanel";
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
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_soulStarLottery.Update();
      }
      
      public function updateBackPack() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_kBackpack.Update();
      }
      
      public function updateLotteryResult() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_soulStarLottery.updateLotteryResult();
      }
      
      public function updateLotteryLeftCount() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_soulStarLottery.updateLotteryInfo();
      }
      
      public function updateBtnStatus() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_soulStarLottery.setBtnStatus(true);
      }
   }
}

