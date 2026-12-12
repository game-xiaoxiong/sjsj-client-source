package control.pass.normalPass
{
   import cfg.Global;
   import flash.display.MovieClip;
   import wx.core.UIComponent;
   
   public class TDWaveShow extends UIComponent
   {
      
      private static var m_waveShow:TDWaveShow;
      
      private static const WAVE_FIRST:int = 0;
      
      private static const WAVE_LAST:int = 1;
      
      private static const MC_COUNT:int = 2;
      
      private static const MC_ARR:Array = ["Fla_TDFirstWave_Mc","Fla_TDLastWave_Mc"];
      
      private var m_waveMcArr:Array = [];
      
      public function TDWaveShow()
      {
         this.layer = 9;
         super();
      }
      
      public static function getShow() : TDWaveShow
      {
         if(!m_waveShow)
         {
            m_waveShow = new TDWaveShow();
         }
         return m_waveShow;
      }
      
      public function showFirstWave() : void
      {
         this.showWaveMc(0);
      }
      
      public function showLastWave() : void
      {
         this.showWaveMc(1);
      }
      
      private function resetAll() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            if(m_waveMcArr[_loc2_])
            {
               _loc1_ = m_waveMcArr[_loc2_];
               _loc1_.stop();
               _loc1_.addFrameScript(_loc1_.totalFrames - 1,null);
               if(_loc1_.parent == this)
               {
                  this.removeChild(_loc1_);
               }
            }
            _loc2_++;
         }
      }
      
      private function showWaveMc(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         if(!m_waveMcArr[param1])
         {
            _loc2_ = Global.g_ResourcesManager.getResForDisObj(MC_ARR[param1]) as MovieClip;
            m_waveMcArr[param1] = _loc2_;
         }
         _loc2_ = m_waveMcArr[param1];
         if(_loc2_)
         {
            this.addChild(_loc2_);
            this.show();
            _loc2_.gotoAndPlay(1);
            _loc2_.addFrameScript(_loc2_.totalFrames - 1,onWaveComplete);
         }
      }
      
      private function onWaveComplete() : void
      {
         this.resetAll();
         this.hide();
      }
   }
}

