package ui.skin
{
   import flash.display.DisplayObject;
   import utils.ColorTool;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class TplColorMatrixFilterButtonSkin extends StatefulSkinBase
   {
      
      private var m_source:DisplayObject;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      public function TplColorMatrixFilterButtonSkin(param1:EdgeMetrics, param2:DisplayObject)
      {
         super();
         this.m_edgeMetrics = param1;
         this.m_source = param2;
         this.addStateChild(param2,true);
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
         this.m_source.width = param1;
         this.m_source.height = param2;
      }
      
      private function addStateChild(param1:DisplayObject, param2:Boolean) : void
      {
         param1.visible = param2;
         addChild(param1);
      }
      
      private function upState() : void
      {
         this.m_source.filters = null;
      }
      
      private function overState() : void
      {
         ColorTool.setButtonBrightFilter(this.m_source);
      }
      
      private function downState() : void
      {
         ColorTool.setButtonGrayFilter(this.m_source);
      }
      
      private function disabledState() : void
      {
         this.m_source.filters = ColorTool.FILTER_GREY_COLOR;
      }
   }
}

