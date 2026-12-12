package ui.skin
{
   import control.load.ResetBitmap;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import ui.base.UIFactory;
   import utils.ColorTool;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class SoulItemSkin extends StatefulSkinBase
   {
      
      private var source:ResetBitmap;
      
      private var _edgeMetrics:EdgeMetrics;
      
      private var m_soulFrame:Bitmap;
      
      public function SoulItemSkin(param1:EdgeMetrics, param2:ResetBitmap)
      {
         super();
         this._edgeMetrics = param1;
         this.m_soulFrame = UIFactory.getBitmap("SJ_Soul_AvatarBox");
         this.addStateChild(this.m_soulFrame,true);
         this.source = param2;
         this.addStateChild(param2,true);
         this.source.x = (this.m_soulFrame.width - this.source.width) / 2;
         this.source.y = (this.m_soulFrame.height - this.source.height) / 2;
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         super.updateDisplayList(param1,param2,param3);
         switch(param3)
         {
            case StatelessType.UP:
               this.upState();
               break;
            case StatelessType.OVER:
               this.overState();
               break;
            case StatelessType.DOWN:
               this.downState();
               break;
            case StatelessType.DISABLED:
               this.disabledState();
               break;
            case StatelessType.SELECTED_UP:
               this.overState();
               break;
            case StatelessType.SELECTED_OVER:
               this.overState();
               break;
            case StatelessType.SELECTED_DOWN:
               this.overState();
               break;
            case StatelessType.SELECTED_DISABLED:
               this.overState();
         }
         this.source.x = (param1 - this.source.width) / 2;
         this.source.y = (param2 - this.source.height) / 2;
      }
      
      private function addStateChild(param1:DisplayObject, param2:Boolean) : void
      {
         param1.visible = param2;
         addChild(param1);
      }
      
      private function upState() : void
      {
         this.source.filters = null;
      }
      
      private function overState() : void
      {
         ColorTool.setButtonBrightFilter(this.source);
      }
      
      private function downState() : void
      {
         ColorTool.setButtonGrayFilter(this.source);
      }
      
      private function disabledState() : void
      {
         this.source.filters = ColorTool.FILTER_GREY_COLOR;
      }
   }
}

