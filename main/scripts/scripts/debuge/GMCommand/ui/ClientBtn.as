package debuge.GMCommand.ui
{
   import debuge.GMCommand.Control.CommandModule;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class ClientBtn
   {
      
      private var m_content:MovieClip;
      
      private var m_clientTxt:TextField;
      
      private var m_clickCallback:Function;
      
      private var m_visible:Boolean;
      
      private var m_enable:Boolean;
      
      public function ClientBtn(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         m_clientTxt = m_content["fla_txt"];
         m_clientTxt.mouseEnabled = false;
         m_content.addEventListener("click",onMouseClick);
      }
      
      public function get enable() : Boolean
      {
         return m_enable;
      }
      
      public function set enable(param1:Boolean) : void
      {
         m_enable = param1;
      }
      
      public function get visible() : Boolean
      {
         return m_content.visible;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      public function setTxt(param1:String) : void
      {
         if(param1.length > 7)
         {
            param1 = param1.substr(0,7);
         }
         m_clientTxt.text = param1;
      }
      
      public function setCallback(param1:Function) : void
      {
         m_clickCallback = param1;
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         if(m_clickCallback != null)
         {
            m_clickCallback();
            CommandModule.getInstance().closePanel();
         }
      }
   }
}

