package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.core.EdgeMetrics;
   import wx.skin.StatelessSkinBase;
   
   public class NPCPanelSkin extends StatelessSkinBase
   {
      
      private var m_bg:DisplayObject;
      
      private var em:EdgeMetrics;
      
      public function NPCPanelSkin()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.m_bg = GlobalResource.getDisplayObject(GlobalResource.NPC_BG);
         addChild(this.m_bg);
      }
      
      override public function updateDisplayList(param1:int, param2:int) : void
      {
         super.updateDisplayList(param1,param2);
         this.m_bg.width = param1;
         this.m_bg.height = param2;
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.em)
         {
            this.em = new EdgeMetrics(5,5,5,5);
         }
         return this.em;
      }
   }
}

