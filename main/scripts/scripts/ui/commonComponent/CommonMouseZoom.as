package ui.commonComponent
{
   import cfg.Global;
   import control.mouse.MouseControl;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.ui.Mouse;
   
   public class CommonMouseZoom
   {
      
      private var m_content:DisplayObject;
      
      private var m_mouseCursor:MovieClip;
      
      private var width:int;
      
      private var height:int;
      
      public function CommonMouseZoom(param1:DisplayObject, param2:MovieClip, param3:Boolean = true)
      {
         super();
         m_content = param1;
         if(param3)
         {
            m_content.x = 0;
            m_content.y = 0;
         }
         width = m_content.width;
         height = m_content.height;
         m_mouseCursor = param2;
         m_mouseCursor.mouseChildren = false;
         m_mouseCursor.mouseEnabled = false;
         if(m_content && m_mouseCursor)
         {
            m_content.addEventListener("mouseOver",onZoomOver);
            m_content.addEventListener("mouseMove",onZoomOver);
         }
      }
      
      public function get content() : DisplayObject
      {
         return m_content;
      }
      
      protected function onZoomOver(param1:MouseEvent) : void
      {
         Mouse.hide();
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         m_mouseCursor.x = param1.stageX;
         m_mouseCursor.y = param1.stageY;
         Global.g_SceneManager.addChildToScene(m_mouseCursor,10);
         (m_mouseCursor as MovieClip).startDrag();
         _loc2_.addEventListener("mouseMove",onZoomMove);
         _loc2_.addEventListener("mouseOut",onZoomOut);
      }
      
      public function showCursor(param1:Boolean) : void
      {
         if(param1)
         {
            m_content.addEventListener("mouseOver",onZoomOver);
            m_content.addEventListener("mouseMove",onZoomOver);
            m_content.addEventListener("mouseMove",onZoomMove);
         }
         else
         {
            Mouse.show();
            m_content.removeEventListener("mouseOver",onZoomOver);
            m_content.removeEventListener("mouseMove",onZoomOver);
            m_content.removeEventListener("mouseMove",onZoomMove);
            m_content.removeEventListener("mouseOut",onZoomOut);
            if(m_mouseCursor && m_mouseCursor.parent)
            {
               m_mouseCursor.parent.removeChild(m_mouseCursor);
            }
         }
      }
      
      protected function onZoomMove(param1:MouseEvent) : void
      {
         Mouse.hide();
      }
      
      public function onZoomOut(param1:MouseEvent = null) : void
      {
         var _loc2_:DisplayObject = m_content;
         Mouse.show();
         m_mouseCursor.stopDrag();
         MouseControl.getInstance().backToNormalDrag();
         if(Global.g_SceneManager.contains(m_mouseCursor))
         {
            Global.g_SceneManager.removeChildFromScene(m_mouseCursor,10);
         }
      }
   }
}

