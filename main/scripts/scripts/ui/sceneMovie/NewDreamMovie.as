package ui.sceneMovie
{
   import animation.ITween;
   import animation.MultiAnimation;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.passData.PassData;
   import event.GameEvent;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import ui.base.UIFactory;
   import utils.DisplayTool;
   
   public class NewDreamMovie extends EventDispatcher implements ITween
   {
      
      private static var m_instance:NewDreamMovie;
      
      private static const delayTime:int = 2500;
      
      private var m_frame:Bitmap;
      
      private var m_newInstance:Bitmap;
      
      private var m_hasOpen:Bitmap;
      
      private var m_backGround:ResetBitmap;
      
      private var m_passData:PassData;
      
      private var m_currTime:int;
      
      private var m_value:Array;
      
      private var m_animation:MultiAnimation;
      
      private var m_tweenArr:Array;
      
      private var m_container:DisplayObjectContainer;
      
      public function NewDreamMovie()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : NewDreamMovie
      {
         if(!m_instance)
         {
            m_instance = new NewDreamMovie();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         m_frame = UIFactory.getBitmap("SJ_Dream_OpenTips_Frame");
         m_newInstance = UIFactory.getBitmap("SJ_Dream_OpenTips_NewInstance");
         m_hasOpen = UIFactory.getBitmap("SJ_Dream_OpenTips_HasOpen");
         m_backGround = new ResetBitmap();
         m_backGround.scaleX = m_backGround.scaleY = 0.5;
         m_backGround.x = m_backGround.y = 2;
         m_container = new Sprite();
         m_container.addChild(m_frame);
         m_container.addChild(m_backGround);
         m_container.addChild(m_newInstance);
         m_container.addChild(m_hasOpen);
         initAnimation();
      }
      
      private function initAnimation() : void
      {
         m_tweenArr = [];
         m_container.x = 1000;
         m_container.y = 330;
         m_value = [[m_container.x - m_container.width + 2,m_container.x],[350,350],[0 + 2500,2450]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_container,"x",m_container.x,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_newInstance.alpha = 0;
         m_newInstance.scaleX = 5;
         m_newInstance.scaleY = m_newInstance.scaleX;
         m_value = [[1],[140],[350 + 2500]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_newInstance,"alpha",m_newInstance.alpha,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1,0.95,1],[140,35,35],[350 + 2500,0,0]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_newInstance,"scaleX",m_newInstance.scaleX,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1,0.95,1],[140,35,35],[350 + 2500,0,0]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_newInstance,"scaleY",m_newInstance.scaleY,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_hasOpen.alpha = 0;
         m_hasOpen.scaleX = 5;
         m_hasOpen.scaleY = m_hasOpen.scaleX;
         m_value = [[1],[140],[525 + 2500]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_hasOpen,"alpha",m_hasOpen.alpha,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1,0.95,1],[140,35,35],[350 + 2500,0,0]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_hasOpen,"scaleX",m_hasOpen.scaleX,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1,0.95,1],[140,35,35],[350 + 2500,0,0]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_hasOpen,"scaleY",m_hasOpen.scaleY,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function start(param1:int) : void
      {
         m_passData = GameData.g_passKeyBox.getValue(param1) as PassData;
         if(m_passData == null)
         {
            return;
         }
         if(staticCFG.GameArea == 1)
         {
            TweenControl.getInstance().addTween(this);
         }
         else
         {
            Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",gameSceneTypeChangeSuccess);
         }
         m_backGround.getBitmapDataByStr(m_passData.bossBitmap);
         reset();
         Global.g_SceneManager.addChildToScene(m_container,9);
      }
      
      private function gameSceneTypeChangeSuccess(param1:GameEvent) : void
      {
         if(staticCFG.GameArea == 1)
         {
            Global.g_NetEvents.removeEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",gameSceneTypeChangeSuccess);
            TweenControl.getInstance().addTween(this);
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:MultiAnimation = null;
         m_currTime += param1;
         if(m_currTime < 3850 + 2500)
         {
            for each(_loc2_ in m_tweenArr)
            {
               _loc2_.refresh(param1);
            }
            m_newInstance.x = 75 - m_newInstance.width / 2;
            m_newInstance.y = 34 - m_newInstance.height / 2;
            m_hasOpen.x = 72 - m_hasOpen.width / 2;
            m_hasOpen.y = 76 - m_hasOpen.height / 2;
         }
         else
         {
            DisplayTool.removeFromStage(m_container);
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      private function reset() : void
      {
         var _loc1_:MultiAnimation = null;
         for each(_loc1_ in m_tweenArr)
         {
            _loc1_.reset();
         }
         m_currTime = 0;
         m_newInstance.alpha = 0;
         m_newInstance.scaleX = m_newInstance.scaleY = 5;
         m_hasOpen.alpha = 0;
         m_hasOpen.scaleX = m_hasOpen.scaleY = 5;
         m_container.x = 1000;
      }
      
      public function destroy() : void
      {
      }
   }
}

