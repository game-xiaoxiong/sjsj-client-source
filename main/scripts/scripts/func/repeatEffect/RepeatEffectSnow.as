package func.repeatEffect
{
   import cfg.Global;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import utils.DisplayTool;
   
   public class RepeatEffectSnow extends BaseRepeatEffect
   {
      
      private var m_mcEffect:MovieClip;
      
      public function RepeatEffectSnow()
      {
         super();
         this.loadSwf("KingdomEffectSnow");
      }
      
      override protected function initAfterLoaded() : void
      {
         var _loc1_:int = 0;
         m_mcEffect = Global.g_ResourcesManager.getResForDisObj("Fla_Snow_Background_Mc") as MovieClip;
         m_mcEffect.mouseEnabled = false;
         m_mcEffect.mouseChildren = false;
         this.addChild(m_mcEffect);
         m_bottomLayer.graphics.beginFill(0,0.1);
         m_bottomLayer.graphics.drawRect(0,0,1000,560);
         m_bottomLayer.graphics.endFill();
         m_createTime = 40;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_bitmapArr.push(createBitmap(_loc1_));
            _loc1_++;
         }
         m_isComplete = true;
      }
      
      private function createBitmap(param1:int) : BitmapData
      {
         var _loc2_:Shape = new Shape();
         _loc2_.graphics.beginFill(16777215,1);
         if(param1 == 4)
         {
            _loc2_.graphics.drawRect(1,1,4,4);
            _loc2_.graphics.drawRect(1,1,1,1);
            _loc2_.graphics.drawRect(1,4,1,1);
            _loc2_.graphics.drawRect(4,1,1,1);
            _loc2_.graphics.drawRect(4,4,1,1);
         }
         else
         {
            _loc2_.graphics.drawRect(1,1,param1,param1);
         }
         _loc2_.graphics.endFill();
         var _loc3_:BitmapData = new BitmapData(param1 + 2,param1 + 2,true,0);
         _loc3_.draw(_loc2_);
         return _loc3_;
      }
      
      override protected function resetRender(param1:RepeatEffectRender) : void
      {
         param1.resetCounter();
         param1.x = Math.random() * 1000;
         param1.y = 0;
         var _loc2_:Number = (Math.random() - 0.5) * 3.141592653589793 / 20;
         var _loc3_:Number = param1.bitmapType * 0.02 + Math.random() * 0.03;
         param1.speedX = Math.sin(_loc2_) * _loc3_;
         param1.speedY = Math.cos(_loc2_) * _loc3_;
         param1.vibrateTime = Math.random() * 500 + 1000;
         param1.vibrateX = 3;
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
   }
}

