package func.expedTreeman.exchange
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.expedTreeman.ExpedTreemanControl;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_page;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ExpedTreemanExhangeView extends UIComponent
   {
      
      private const MAX_ITEM_NUM:int = 12;
      
      private var m_content:MovieClip;
      
      private var m_exchangeVec:Vector.<ExpedTreemanExchangeItem>;
      
      private var m_btnClose:F_button;
      
      private var m_txtResCount:F_label;
      
      private var m_mcPage:F_page;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      public function ExpedTreemanExhangeView()
      {
         super();
         this.hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_ExpedTreeman_Exchange") as MovieClip;
         m_content.x = 173;
         m_content.y = 85;
         this.addElement(m_content);
         m_exchangeVec = new Vector.<ExpedTreemanExchangeItem>();
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            m_exchangeVec.push(new ExpedTreemanExchangeItem(m_content["fla_mcExchangeItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_mcPage = new F_page(m_content["fla_mcPage"] as MovieClip);
         m_mcPage.maxPage = (ExpedTreemanControl.getInatance().getLength() + 12 - 1) / 12;
         m_mcPage.addEventListener("change",onPageChange);
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onClose);
         m_txtResCount = new F_label(m_content["fla_exchangeNum"] as TextField);
         m_txtResCount.bold = true;
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.updatePanel();
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override public function show() : void
      {
         super.show();
         this.updatePanel();
      }
      
      public function updatePanel() : void
      {
         var _loc2_:int = 0;
         var _loc3_:ExpedTreemanExchangeItem = null;
         var _loc1_:ExpedTreemanExchangeData = null;
         m_txtResCount.text = ExpedTreemanControl.getInatance().itemCount.toString();
         _loc2_ = 0;
         while(_loc2_ < 12)
         {
            _loc3_ = m_exchangeVec[_loc2_];
            _loc1_ = ExpedTreemanControl.getInatance().getExchangeDataByIndex(_loc2_ + (m_mcPage.currentPage - 1) * 12);
            if(_loc1_)
            {
               _loc3_.visible = true;
               _loc3_.exchangeItemData = _loc1_;
               _loc3_.updateItem();
            }
            else
            {
               _loc3_.visible = false;
            }
            _loc2_++;
         }
      }
   }
}

