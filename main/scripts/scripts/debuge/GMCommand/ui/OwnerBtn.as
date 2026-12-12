package debuge.GMCommand.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class OwnerBtn extends CommonSubUI
   {
      
      private var m_mcClick:MovieClip;
      
      private var m_ox:Number;
      
      private var m_oy:Number;
      
      public function OwnerBtn(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_mcClick = m_content["fla_mcClick"];
         m_mcClick.buttonMode = true;
         m_mcClick.addEventListener("click",onMouseClick);
         m_mcClick.addEventListener("mouseOver",onMouseOver);
         m_mcClick.addEventListener("mouseOut",onMouseOut);
         m_mcClick.addEventListener("mouseDown",onMouseDown);
         m_mcClick.addEventListener("mouseUp",onMouseUp);
         m_ox = m_content.x;
         m_oy = m_content.y;
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         m_content.x = m_ox - 2;
         m_content.y = m_oy - 2;
         m_content.filters = [new DropShadowFilter()];
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         m_content.x = m_ox;
         m_content.y = m_oy;
         m_content.filters = [];
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         m_content.x = m_ox;
         m_content.y = m_oy;
         m_content.filters = [];
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         m_content.x = m_ox - 2;
         m_content.y = m_oy - 2;
         m_content.filters = [new DropShadowFilter()];
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         (this.m_parentPanel as CommandForUs).startMovie(m_uiIndex);
      }
   }
}

