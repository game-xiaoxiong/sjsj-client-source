package ui.commonComponent
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.ImageProcessUtil;
   import utils.easing.TweenUtil;
   
   public class CommonMcButton extends EventDispatcher
   {
      
      public static const BUTTON_TYPE_NORMAL:int = 0;
      
      private var m_content:MovieClip;
      
      private var m_tag:Object;
      
      private var m_buttonType:int;
      
      private var m_txtLabel:F_label;
      
      private var m_label:String;
      
      public function CommonMcButton(param1:MovieClip, param2:int = 0)
      {
         super();
         m_content = param1;
         m_content.buttonMode = true;
         if(m_content["fla_txtLabel"] == null)
         {
            m_txtLabel = new F_label(new TextField());
         }
         else
         {
            (m_content["fla_txtLabel"] as TextField).mouseEnabled = false;
            m_txtLabel = new F_label(m_content["fla_txtLabel"]);
         }
         m_buttonType = param2;
         initMcButton();
      }
      
      public function get label() : String
      {
         return m_label;
      }
      
      public function set label(param1:String) : void
      {
         m_label = param1;
         this.m_txtLabel.text = m_label;
      }
      
      private function initMcButton() : void
      {
         switch(m_buttonType)
         {
            case 0:
               m_content.alpha = 0.6;
         }
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_content.addEventListener("mouseDown",onMouseDown);
         m_content.addEventListener("mouseUp",onMouseUp);
         m_content.addEventListener("click",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
         switch(m_buttonType)
         {
            case 0:
               ImageProcessUtil.getInstance().normal(m_content);
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
         switch(m_buttonType)
         {
            case 0:
               ImageProcessUtil.getInstance().brightness(m_content,50);
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
         switch(m_buttonType)
         {
            case 0:
               TweenUtil.tweenTo(m_content,0.5,{"alpha":0.6});
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
         switch(m_buttonType)
         {
            case 0:
               TweenUtil.tweenTo(m_content,0.5,{"alpha":1});
         }
      }
   }
}

