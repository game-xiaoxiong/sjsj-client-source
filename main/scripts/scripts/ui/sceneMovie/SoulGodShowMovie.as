package ui.sceneMovie
{
   import animation.ITween;
   import animation.MultiAnimation;
   import cfg.Global;
   import control.TweenControl;
   import data.SoulAvatarData;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   
   public class SoulGodShowMovie extends EventDispatcher implements ITween
   {
      
      private static var m_instance:SoulGodShowMovie;
      
      private const NAMEX:int = 0;
      
      private const NAMEY:int = 0;
      
      private var m_soulName:TextField;
      
      private var m_nameBitmap:Bitmap;
      
      private var m_animation:MultiAnimation;
      
      private var m_value:Array;
      
      private var m_tweenArr:Array;
      
      private var m_currentTime:int;
      
      private var m_soulData:SoulAvatarData;
      
      public function SoulGodShowMovie()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         var _loc1_:GlowFilter = new GlowFilter(13434624,1,2,2,3);
         var _loc2_:GlowFilter = new GlowFilter(0,1,5,5,3);
         m_nameBitmap = new Bitmap();
         m_tweenArr = [];
         m_value = [[1],[200],[600]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"scaleX",5,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"scaleY",5,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1,0],[200,200],[600,1200]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"alpha",0,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[0],[200],[600]];
         m_animation = new MultiAnimation();
         m_animation.isCenterXY(true);
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"x",0,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[0,0 - 50],[200,200],[200,1200]];
         m_animation = new MultiAnimation();
         m_animation.isCenterXY(true);
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"y",0,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
      }
      
      public function start(param1:Sprite) : void
      {
         m_nameBitmap.bitmapData = Global.g_ResourcesManager.getResForBitmap("Fla_ShiDaGaoShou");
         m_nameBitmap.alpha = 0;
         m_nameBitmap.scaleX = 5;
         m_nameBitmap.scaleY = 5;
         m_nameBitmap.y = 600 - m_nameBitmap.height / 2;
         m_nameBitmap.x = -m_nameBitmap.width / 2;
         resetAnimation();
         param1.addChild(m_nameBitmap);
         TweenControl.getInstance().addTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:MultiAnimation = null;
         for each(_loc2_ in m_tweenArr)
         {
            _loc2_.refresh(param1);
         }
         if(m_currentTime > 2100)
         {
            setCompleted();
         }
      }
      
      private function setCompleted() : void
      {
         TweenControl.getInstance().removeTween(this);
         m_currentTime = 0;
      }
      
      public function resetAnimation() : void
      {
         var _loc1_:MultiAnimation = null;
         for each(_loc1_ in m_tweenArr)
         {
            _loc1_.reset();
         }
         m_currentTime = 0;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

