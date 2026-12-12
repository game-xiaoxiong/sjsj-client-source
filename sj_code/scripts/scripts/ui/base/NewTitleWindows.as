package ui.base
{
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import ui.PopUpControl;
   import ui.skin.CloseButtonSkin2;
   import ui.skin.PanelSkin2;
   import wx.component.TitleWindow;
   
   public class NewTitleWindows extends XyAbsTitleWindow
   {
      
      public function NewTitleWindows()
      {
         super();
         this.init();
         this.initSkin();
      }
      
      private function init() : void
      {
         addEventListener(MouseEvent.CLICK,this.stopClickEvent);
      }
      
      protected function initSkin() : void
      {
         skin = PanelSkin2;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         titleLb.fontColor = 8256;
         titleLb.fontSize = 18;
         titleLb.bold = true;
         titleLb.filters = [new GlowFilter(8322559,1,2,2,5)];
         closeBtn.skin = null;
         closeBtn.skin = CloseButtonSkin2;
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
         titleLb.move(0,3);
         if(Boolean(m_skinInstance))
         {
            this.closeBtn.move(param1 - m_skinInstance.edgeMetrics.right - this.closeBtn.width - 22,4);
         }
         else
         {
            this.closeBtn.move(param1 - this.closeBtn.width - 22,4);
         }
      }
      
      protected function stopClickEvent(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
   }
}

