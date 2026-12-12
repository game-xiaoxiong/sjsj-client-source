package ui.skin
{
   import cfg.Global;
   import flash.display.MovieClip;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class MovieClipSkin extends StatefulSkinBase
   {
      
      private var m_mySkin:MovieClip;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      private var m_completed:Boolean = true;
      
      public function MovieClipSkin(param1:String)
      {
         super();
         this.m_mySkin = Global.g_ResourcesManager.namespace1::getResForDisObj(param1) as MovieClip;
         this.m_mySkin.gotoAndStop(1);
         this.addChild(this.m_mySkin);
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.m_edgeMetrics)
         {
            this.m_edgeMetrics = new EdgeMetrics(0,0,0,0);
         }
         return this.m_edgeMetrics;
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         super.updateDisplayList(param1,param2,param3);
         if(this.m_completed == true)
         {
            if(param3 == StatelessType.OVER)
            {
               this.m_mySkin.gotoAndPlay(2);
               this.m_completed = false;
            }
         }
         else if(param3 != StatelessType.OVER)
         {
            this.m_mySkin.gotoAndStop(1);
            this.m_completed = true;
         }
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
