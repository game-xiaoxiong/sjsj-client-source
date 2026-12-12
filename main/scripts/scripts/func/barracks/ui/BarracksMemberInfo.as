package func.barracks.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.data.BarracksDataControl;
   import uiComponent.text.F_label;
   
   public class BarracksMemberInfo
   {
      
      private var m_content:MovieClip;
      
      private var m_items:Vector.<BarracksMemberItem>;
      
      private var m_memItem:BarracksMemberItem;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtCurPage:F_label;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 2;
      
      public var m_type:int;
      
      public function BarracksMemberInfo(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_items = new Vector.<BarracksMemberItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_memItem = new BarracksMemberItem(m_content["fla_mcMemberItem" + _loc1_] as MovieClip);
            m_items.push(m_memItem);
            _loc1_++;
         }
         m_btnPrePage = m_content["fla_btnPrePage"] as SimpleButton;
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnNextPage = m_content["fla_btnNextPage"] as SimpleButton;
         m_btnNextPage.addEventListener("click",onNextPage);
         m_txtCurPage = new F_label(m_content["fla_textPageNum"] as TextField);
         updatePanel();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            updatePanel();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            updatePanel();
         }
      }
      
      public function updatePanel() : void
      {
         var _loc1_:int = 0;
         m_txtCurPage.text = m_curPage + "/" + m_maxPage;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_items[_loc1_].setData(BarracksDataControl.getInstance().getMemberByIndex(_loc1_ + (m_curPage - 1) * 6),m_type);
            _loc1_++;
         }
      }
   }
}

