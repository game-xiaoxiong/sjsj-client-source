package control.catchAnything
{
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class CatchItemSubUI extends CommonSubUI
   {
      
      private var m_container:DisplayObjectContainer;
      
      public function CatchItemSubUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         this.addEventListener("complete",onComplete);
      }
      
      private function onComplete(param1:Event) : void
      {
         m_container.addChild(m_content);
      }
      
      public function initPos(param1:DisplayObjectContainer, param2:Number, param3:Number, param4:Object) : void
      {
         m_parentPanel = param4 as UIComponent;
         m_container = param1;
         setter("x",param2);
         setter("y",param3);
         readyToUpdate();
         startLoad();
      }
   }
}

