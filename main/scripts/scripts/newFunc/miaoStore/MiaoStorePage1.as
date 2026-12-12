package newFunc.miaoStore
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   
   public class MiaoStorePage1
   {
      
      private var m_content:MovieClip;
      
      private var SOUL_ID:int = 10040;
      
      private var SOUL_SKIN:int = 100;
      
      private var m_currentPage:int = 1;
      
      private var m_page1Panel:YishiGetPanel;
      
      private var m_page2Panel:YishiMixPanel;
      
      private var m_btnOpen1:F_button;
      
      private var m_btnOpen2:F_button;
      
      public function MiaoStorePage1(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_page1Panel = new YishiGetPanel(m_content["fla_GetPage"] as MovieClip);
         m_page2Panel = new YishiMixPanel(m_content["fla_mixPage"] as MovieClip);
         m_page1Panel.visible = false;
         m_page2Panel.visible = false;
         m_btnOpen1 = new F_button(m_content["fla_btn1"] as SimpleButton);
         m_btnOpen1.addEventListener("click",onItemClick1);
         m_btnOpen2 = new F_button(m_content["fla_btn2"] as SimpleButton);
         m_btnOpen2.addEventListener("click",onItemClick2);
      }
      
      public function update() : void
      {
         if(!m_content)
         {
            return;
         }
         m_page2Panel.update();
      }
      
      private function onItemClick1(param1:MouseEvent) : void
      {
         m_page1Panel.visible = true;
         m_page2Panel.visible = false;
      }
      
      private function onItemClick2(param1:MouseEvent) : void
      {
         m_page1Panel.visible = false;
         m_page2Panel.visible = true;
         m_page2Panel.update();
      }
   }
}

