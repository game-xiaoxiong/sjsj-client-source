package func.mallActivity.fashionActivity.panel
{
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import func.mallActivity.fashionActivity.MallFashionActivityControl;
   import func.mallActivity.fashionActivity.data.MallFashionActivityData;
   import func.mallActivity.tryFashion.MallTryFashionControl;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_page;
   import uiComponent.window.WindowPage;
   
   public class MallFashionActivityShowPart1 extends WindowPage
   {
      
      private var m_itemNum:int;
      
      private var m_mallItemList:Array;
      
      private var m_mcPage:F_page;
      
      private var m_btnViewMore:F_button;
      
      public function MallFashionActivityShowPart1(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:MallFashionItem1 = null;
         m_mallItemList = [];
         m_itemNum = 0;
         while(true)
         {
            _loc1_ = m_content["fla_mcPropItem" + (m_itemNum + 1)];
            if(!_loc1_)
            {
               break;
            }
            _loc2_ = new MallFashionItem1(_loc1_,"mallFashionActivity");
            _loc2_.showTryUse = true;
            m_mallItemList.push(_loc2_);
            m_itemNum = m_itemNum + 1;
         }
         m_mcPage = new F_page(m_content["fla_mcPage"]);
         m_mcPage.rollAround = true;
         m_mcPage.maxPage = (MallFashionActivityControl.getInstance().getPartForSaleList().length + m_itemNum - 1) / m_itemNum;
         m_mcPage.addEventListener("change",onPageChange);
         MallTryFashionControl.getInstance().initPanel(m_content["fla_mcTryFashion"] as MovieClip,0,"mallFashionActivity");
         MallMainViewControl.getInstance().canTryFashion = true;
      }
      
      private function onViewMore(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView(true);
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         var _loc3_:MallFashionActivityData = null;
         var _loc2_:int = 0;
         var _loc1_:Array = MallFashionActivityControl.getInstance().getPartForSaleList();
         _loc2_ = 0;
         while(_loc2_ < m_itemNum)
         {
            if(_loc2_ > 1)
            {
               _loc3_ = MallFashionActivityControl.getInstance().getActivityDataByIndex(_loc2_ - 4);
            }
            else
            {
               _loc3_ = MallFashionActivityControl.getInstance().getActivityDataByIndex(_loc2_ + 1);
            }
            (m_mallItemList[_loc2_] as MallFashionItem1).setData(MallDataControl.getInstance().getMallDataByIndex(_loc1_[_loc2_]),_loc3_);
            _loc2_++;
         }
      }
      
      override public function switchToPage() : void
      {
         this.refreshPage();
      }
   }
}

