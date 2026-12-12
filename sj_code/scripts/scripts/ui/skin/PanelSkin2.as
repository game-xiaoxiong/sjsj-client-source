package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.core.EdgeMetrics;
   import wx.skin.StatelessSkinBase;
   
   public class PanelSkin2 extends StatelessSkinBase
   {
      
      private var background:DisplayObject;
      
      private var em:EdgeMetrics;
      
      public function PanelSkin2()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.background = GlobalResource.getDisplayObject(GlobalResource.NEW_PANEL_FRAME);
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
            this.em = new EdgeMetrics(25,35,25,15);
         }
         return this.em;
      }
   }
}

