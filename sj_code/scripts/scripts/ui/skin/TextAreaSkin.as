package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.core.EdgeMetrics;
   import wx.skin.StatelessSkinBase;
   
   public class TextAreaSkin extends StatelessSkinBase
   {
      
      private var background:DisplayObject;
      
      private var edgeM:EdgeMetrics;
      
      public function TextAreaSkin()
      {
         super();
      }
      
      override public function updateDisplayList(param1:int, param2:int) : void
      {
         super.updateDisplayList(param1,param2);
         if(!this.background)
         {
            this.background = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
            addChild(this.background);
         }
         this.background.width = param1;
         this.background.height = param2;
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.edgeM)
         {
            this.edgeM = new EdgeMetrics(3,3,3,3);
         }
         return this.edgeM;
      }
   }
}

