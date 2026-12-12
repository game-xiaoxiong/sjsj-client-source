package func.repeatEffect
{
   import cfg.Global;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import utils.DisplayTool;
   
   public class RepeatEffectHalloween extends BaseRepeatEffect
   {
      
      private var m_mcEffect:MovieClip;
      
      public function RepeatEffectHalloween()
      {
         super();
         this.loadSwf("KingdomEffectHalloween",false);
         this.loadBitmap("monster_guihun_nv_run",false);
         this.loadBitmap("monster_guihun_nan_run",true);
      }
      
      override protected function initAfterLoaded() : void
      {
         m_mcEffect = Global.g_ResourcesManager.getResForDisObj("Fla_Kingdom_BackGround_Halloween") as MovieClip;
         m_mcEffect.mouseEnabled = false;
         m_mcEffect.x = -6;
         m_mcEffect.y = -12;
         this.addChild(m_mcEffect);
         m_createTime = 5000;
         m_showList.push(new HalloweenEffectRender(createBitmap("monster_guihun_nan_run"),0,m_drawLayer.graphics));
         m_showList.push(new HalloweenEffectRender(createBitmap("monster_guihun_nv_run"),0,m_drawLayer.graphics));
      }
      
      private function createBitmap(param1:String) : BitmapData
      {
         var _loc2_:BitmapData = Global.g_ResourcesManager.getResForBitmap(param1);
         var _loc3_:BitmapData = new BitmapData(int(_loc2_.width / 4) + 2,_loc2_.height + 2,true,0);
         _loc3_.copyPixels(_loc2_,new Rectangle(0,0,_loc2_.width / 4,_loc2_.height),new Point(1,1));
         return _loc3_;
      }
      
      override public function start() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         DisplayTool.playMovieClip(m_mcEffect);
         super.start();
      }
      
      override public function stop() : void
      {
         DisplayTool.stopMovieClip(m_mcEffect);
         super.stop();
      }
      
      override protected function createEffect() : void
      {
      }
   }
}

