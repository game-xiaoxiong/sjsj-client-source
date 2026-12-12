package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.core.EdgeMetrics;
   import wx.skin.StatelessSkinBase;
   
   public class PanelPropListSkin extends StatelessSkinBase
   {
      
      private var background:DisplayObject;
      
      private var em:EdgeMetrics;
      
      public function PanelPropListSkin()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.background = GlobalResource.getDisplayObject(GlobalResource.PANEL);
         addChild(this.background);
      }
      
      override public function updateDisplayList(param1:int, param2:int) : void
      {
         super.updateDisplayList(param1,param2);
         this.background.width = param1;
         this.background.height = param2;
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.em)
         {
            this.em = new EdgeMetrics(3,30,3,3);
         }
         return this.em;
      }
   }
}

