package ui.skin
{
   import cfg.Global;
   import flash.display.MovieClip;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class SelMovieClipSkin extends StatefulSkinBase
   {
      
      private var m_movieClip:MovieClip;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      private var m_currentFrame:int;
      
      public function SelMovieClipSkin(param1:String)
      {
         super();
         this.fromMovieClip(param1);
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.m_edgeMetrics)
         {
            this.m_edgeMetrics = new EdgeMetrics(0,0,0,0);
         }
         return this.m_edgeMetrics;
      }
      
      private function fromMovieClip(param1:String) : void
      {
         this.m_movieClip = Global.g_ResourcesManager.namespace1::getResForDisObj(param1) as MovieClip;
         this.m_movieClip.gotoAndStop(1);
         this.addChild(this.m_movieClip);
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         super.updateDisplayList(param1,param2,param3);
         switch(param3)
         {
            case StatelessType.UP:
               if(this.m_currentFrame != 1)
               {
                  this.m_currentFrame = 1;
                  this.m_movieClip.gotoAndStop(this.m_currentFrame);
               }
               break;
            case StatelessType.OVER:
            case StatelessType.DOWN:
               if(this.m_currentFrame != 2)
               {
                  this.m_currentFrame = 2;
                  this.m_movieClip.gotoAndStop(this.m_currentFrame);
               }
               break;
            case StatelessType.DISABLED:
               break;
            case StatelessType.SELECTED_UP:
            case StatelessType.SELECTED_OVER:
            case StatelessType.SELECTED_DOWN:
               if(this.m_currentFrame != 3)
               {
                  this.m_currentFrame = 3;
                  this.m_movieClip.gotoAndStop(this.m_currentFrame);
               }
               break;
            case StatelessType.SELECTED_DISABLED:
         }
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
