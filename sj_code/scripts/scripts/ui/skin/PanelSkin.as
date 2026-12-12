package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.core.EdgeMetrics;
   import wx.skin.StatelessSkinBase;
   
   public class PanelSkin extends StatelessSkinBase
   {
      
      private var background:DisplayObject;
      
      private var em:EdgeMetrics;
      
      private var m_clsType:Class;
      
      public function PanelSkin(param1:Class = null, param2:EdgeMetrics = null)
      {
         super();
         if(param1 == null)
         {
            this.m_clsType = GlobalResource.PANEL;
         }
         else
         {
            this.m_clsType = param1;
         }
         if(Boolean(param2))
         {
            this.em = param2;
         }
         this.init();
      }
      
      private function init() : void
      {
         this.background = GlobalResource.getDisplayObject(this.m_clsType);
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
            this.em = new EdgeMetrics(16,36,12,14);
         }
         return this.em;
      }
   }
}

