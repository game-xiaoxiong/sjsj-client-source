package func.kingdom.ui.building.wall
{
   import control.MoneyControl;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.KingdomSoldierConfigData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonWindow;
   
   public class KingdomWallBuyPanel extends CommonWindow
   {
      
      private var m_pageControl:CommonPageControl;
      
      private var m_buyItemVec:Vector.<KingdomSoliderBuyItem>;
      
      private var m_txtFood:TextField;
      
      private var m_txtStone:TextField;
      
      private var m_txtCopper:TextField;
      
      public function KingdomWallBuyPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtCopper = m_mainView["fla_txtCopper"];
         m_txtFood = m_mainView["fla_txtFood"];
         m_txtStone = m_mainView["fla_txtStone"];
         m_pageControl = new CommonPageControl(m_mainView,this,0);
         m_pageControl.dataLength = KingdomSoldierConfigData.getInstance().getDicLength();
         m_buyItemVec = new Vector.<KingdomSoliderBuyItem>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_buyItemVec.push(new KingdomSoliderBuyItem(m_mainView["fla_mcBuySoldier" + _loc1_],this,_loc1_));
            m_pageControl.pushPageItem(m_buyItemVec[_loc1_ - 1]);
            _loc1_++;
         }
         this.x = (1000 - m_mainView.width) / 2;
         this.y = (560 - m_mainView.height) / 2 - 20;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "KingdomLevel";
         mainViewClass = "KingdomLevel_BuySoldier_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_txtCopper.text = MoneyControl.getInstance().copper.toString();
         m_txtFood.text = KingdomDataControl.getInstance().getRealResNumByType(34).toString();
         m_txtStone.text = KingdomDataControl.getInstance().getRealResNumByType(33).toString();
         m_pageControl.abs_update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_pageControl.abs_update();
         m_txtCopper.text = MoneyControl.getInstance().copper.toString();
         m_txtFood.text = KingdomDataControl.getInstance().getRealResNumByType(34).toString();
         m_txtStone.text = KingdomDataControl.getInstance().getRealResNumByType(33).toString();
      }
   }
}

