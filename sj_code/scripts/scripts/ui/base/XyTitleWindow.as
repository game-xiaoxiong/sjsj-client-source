package ui.base
{
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import ui.PopUpControl;
   import ui.skin.PanelSkin;
   import ui.skin.PanelSkin2;
   import wx.component.TitleWindow;
   
   public class XyTitleWindow extends XyAbsTitleWindow
   {
      
      private var windtype:Number;
      
      public function XyTitleWindow(param1:Number = 1)
      {
         super();
         this.windtype = param1;
         this.init();
         this.initSkin();
         this.titleLb.y = 10;
      }
      
      private function init() : void
      {
         addEventListener(MouseEvent.CLICK,this.stopClickEvent);
      }
      
      protected function initSkin() : void
      {
         if(1 == this.windtype)
         {
            skin = PanelSkin;
         }
         else
         {
            skin = PanelSkin2;
         }
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         titleLb.filters = [new DropShadowFilter(0,0,0,1,2,2,20)];
      }
      
      override public function windowClose() : void
      {
         if(TitleWindow(this).isPopUp == true)
         {
            PopUpControl.removePopUp(TitleWindow(this));
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         titleLb.move(0,5);
      }
      
      protected function stopClickEvent(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
   }
}

