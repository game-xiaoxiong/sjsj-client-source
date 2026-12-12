package ui.skin
{
   import flash.display.Bitmap;
   import ui.base.UIFactory;
   import wx.core.EdgeMetrics;
   import wx.skin.StatelessSkinBase;
   
   public class MedalPanelSkin extends StatelessSkinBase
   {
      
      private var background:Bitmap;
      
      private var em:EdgeMetrics;
      
      public function MedalPanelSkin()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.background = UIFactory.getBitmap("standard_rewards_under");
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
            this.em = new EdgeMetrics(5,5,5,5);
         }
         return this.em;
      }
   }
}

