package ui.base
{
   import event.ParameterEvent;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class SjCustomPage extends Sprite
   {
      
      public static const PAGE_CHANGE:String = "PAGE_CHANGE";
      
      private var m_btnPrev:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_text:F_label;
      
      private var m_maxPage:int;
      
      private var m_curPage:int;
      
      public function SjCustomPage(param1:int, param2:int = 1)
      {
         super();
         m_curPage = param2;
         m_maxPage = param1;
      }
      
      public function set nextBtn(param1:SimpleButton) : void
      {
         m_btnNext = param1;
         m_btnNext.addEventListener("click",onBtnNextClick);
      }
      
      public function set preBtn(param1:SimpleButton) : void
      {
         m_btnPrev = param1;
         m_btnPrev.addEventListener("click",onBtnPrevClick);
      }
      
      public function set pageLab(param1:TextField) : void
      {
         m_text = new F_label(param1);
         m_text.text = m_curPage + " / " + m_maxPage;
      }
      
      private function onBtnPrevClick(param1:MouseEvent) : void
      {
         if(m_curPage <= 1)
         {
            return;
         }
         m_curPage = m_curPage - 1;
         m_text.text = m_curPage + " / " + m_maxPage;
         dispatchEvent(new ParameterEvent("PAGE_CHANGE",m_curPage));
      }
      
      private function onBtnNextClick(param1:MouseEvent) : void
      {
         if(m_curPage >= m_maxPage)
         {
            return;
         }
         m_curPage = m_curPage + 1;
         m_text.text = m_curPage + " / " + m_maxPage;
         dispatchEvent(new ParameterEvent("PAGE_CHANGE",m_curPage));
      }
      
      public function reset() : void
      {
         m_curPage = 1;
         m_text.text = m_curPage + " / " + m_maxPage;
      }
      
      public function set maxPage(param1:int) : void
      {
         m_maxPage = param1;
         m_text.text = m_curPage + " / " + m_maxPage;
      }
      
      public function get maxPage() : int
      {
         return m_maxPage;
      }
      
      public function get curPage() : int
      {
         return m_curPage;
      }
   }
}

