package func.riddleGame.ui
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import func.riddleGame.RiddleGameControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DisplayObjectUtils;
   import utils.easing.TweenUtil;
   
   public class RiddleFish extends EventDispatcher
   {
      
      private static const START_STATUS:int = 1;
      
      private static const STOP_STATUS:int = 2;
      
      private static const CLASS_ARR:Array = ["Riddle_SleepFish","Riddle_HappyFish","Riddle_StupidFish","Riddle_SharkFish"];
      
      protected var m_content:MovieClip;
      
      protected var m_normalMc:MovieClip;
      
      protected var m_beatMc:MovieClip;
      
      protected var m_className:String;
      
      protected var m_parent:DisplayObjectContainer;
      
      protected var m_beatTime:int;
      
      protected var m_classType:int;
      
      private var m_y:int;
      
      private var m_name:String;
      
      private var fishStatus:int;
      
      public function RiddleFish(param1:int, param2:DisplayObjectContainer)
      {
         super();
         m_classType = param1;
         m_className = CLASS_ARR[m_classType];
         m_parent = param2;
         m_content = Global.g_ResourcesManager.getResForDisObj(m_className) as MovieClip;
         m_content.hitArea = m_content["fla_mcHit"];
         m_content.scaleX = 1;
         m_content.scaleY = 1;
         try
         {
            m_normalMc = m_content["fla_mcFish"] as MovieClip;
            m_beatMc = m_content["fla_mcBeat"] as MovieClip;
            initFish();
            startCheckHit();
         }
         catch(error:Error)
         {
            PromptControl.getInstance().debugText(error.message,1);
         }
      }
      
      public function get name() : String
      {
         return m_content.name;
      }
      
      public function get y() : int
      {
         return m_content.y;
      }
      
      public function startCheckHit() : void
      {
         Global.g_Stage.addEventListener("enterFrame",onCheckHit);
      }
      
      public function stopCheckHit() : void
      {
         Global.g_Stage.removeEventListener("enterFrame",onCheckHit);
      }
      
      protected function onCheckHit(param1:Event) : void
      {
         if(RiddleGameControl.getInstance().checkHitFish(m_content["fla_mcHit"]))
         {
            abs_beBeated();
         }
      }
      
      private function walkAround(param1:* = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(fishStatus == 2)
         {
            return;
         }
         if(m_classType == 0)
         {
            _loc2_ = CommonUtils.getRandomInRange(264,700);
            _loc3_ = CommonUtils.getRandomInRange(300,500);
         }
         else
         {
            _loc3_ = CommonUtils.getRandomInRange(192,413);
            _loc2_ = CommonUtils.getRandomInRange(182,627);
         }
         var _loc4_:Number = Math.sqrt(Math.pow(m_content.x - _loc2_,2) + Math.pow(m_content.y - _loc3_,2)) / 185;
         var _loc5_:Number = CommonUtils.getRandomInRange(5,15) / 10;
         TweenUtil.tweenTo(m_content,_loc4_,{
            "x":_loc2_,
            "y":_loc3_,
            "onComplete":walkAround
         },_loc5_);
      }
      
      public function startWalk() : void
      {
         fishStatus = 1;
         walkAround();
      }
      
      public function stopWalk() : void
      {
         fishStatus = 2;
         TweenUtil.removeTween(m_content,false);
      }
      
      public function addFish(param1:int, param2:int) : void
      {
         m_content.x = param1;
         m_content.y = param2;
         m_parent.addChild(m_content);
         RiddleGameControl.getInstance().pushFishSprite(this);
      }
      
      public function killFish() : void
      {
         if(m_parent.contains(m_content))
         {
            m_parent.removeChild(m_content);
            DisplayObjectUtils.stopMovieClip(m_content);
         }
         Global.g_Stage.removeEventListener("enterFrame",onCheckHit);
         RiddleGameControl.getInstance().popFishSprite(m_content);
      }
      
      public function abs_beBeated() : void
      {
         PromptControl.getInstance().debugText("击中一条鱼");
      }
      
      private function initFish() : void
      {
         m_beatTime = 0;
         m_normalMc.visible = true;
         m_beatMc.visible = false;
      }
      
      public function get content() : MovieClip
      {
         return m_content;
      }
   }
}

