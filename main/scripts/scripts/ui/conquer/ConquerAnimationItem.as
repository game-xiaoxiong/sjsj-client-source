package ui.conquer
{
   import Loading.LoadingConf;
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class ConquerAnimationItem extends Sprite
   {
      
      public static const MOVE_RIGHT:int = 0;
      
      public static const MOVE_DOWN:int = 1;
      
      public static const SHOW_QUESTION:int = 2;
      
      public static const SHOW_INVERSE:int = 3;
      
      public static const SHOW_SOUL:int = 4;
      
      public static const SHOW_SELECT:int = 5;
      
      public static const ANIMATION_END:String = "ANIMATION_END";
      
      public static var STOP_FRAME:Array = [20,16,2,8,10,12];
      
      private var m_content:MovieClip;
      
      private var m_btnClick:SimpleButton;
      
      private var m_mcSoulHeadHolder:MovieClip;
      
      private var m_soulHead:ConquerSoulMotionlessItem;
      
      private var m_animation:int;
      
      public function ConquerAnimationItem()
      {
         super();
         m_content = Global.g_ResourcesManager.getResForDisObj("FlaConquerSoulItemAnimation") as MovieClip;
         m_mcSoulHeadHolder = m_content["fla_mcSoulHeadHolder"] as MovieClip;
         this.addChild(m_content);
         m_soulHead = new ConquerSoulMotionlessItem();
         m_btnClick = m_mcSoulHeadHolder["fla_btnClick"] as SimpleButton;
         m_btnClick.visible = LoadingConf.g_isMobile;
         this.m_mcSoulHeadHolder.addChild(m_soulHead);
         this.m_mcSoulHeadHolder.swapChildren(m_btnClick,m_soulHead);
      }
      
      public function get btnClick() : SimpleButton
      {
         return this.m_btnClick;
      }
      
      public function setSoulHead(param1:String) : void
      {
         this.m_soulHead.setSoulHead(param1);
      }
      
      public function set state(param1:int) : void
      {
         if(this.m_soulHead)
         {
            this.m_soulHead.state = param1;
         }
      }
      
      public function get state() : int
      {
         return this.m_soulHead.state;
      }
      
      public function playAnimation(param1:int) : void
      {
         if(this.m_soulHead.state == 0 && param1 > 2)
         {
            throw new Error("过关斩将没有设置武将，不能显示武将信息");
         }
         m_animation = param1;
         switch(param1)
         {
            case 0:
               this.showMoveRight();
               break;
            case 1:
               this.showMoveDown();
               break;
            case 2:
               this.showQuestion();
               break;
            case 3:
               this.showInverse();
               break;
            case 4:
               this.showSoul();
               break;
            case 5:
               this.showSelect();
         }
         if(param1 == 0 || param1 == 1 || param1 == 3)
         {
            if(LoadingConf.g_isMobile)
            {
               this.m_content.addEventListener("enterFrame",handler);
            }
            else
            {
               this.m_content.addEventListener("STOP",onFrameStop);
            }
         }
         else if(LoadingConf.g_isMobile)
         {
            this.m_content.removeEventListener("enterFrame",handler);
         }
         else
         {
            this.m_content.removeEventListener("STOP",onFrameStop);
         }
      }
      
      private function handler(param1:Event) : void
      {
         if(this.m_content.currentFrame == STOP_FRAME[m_animation])
         {
            this.m_content.removeEventListener("enterFrame",handler);
            this.m_content.stop();
            onFrameStop(null);
         }
      }
      
      private function onFrameStop(param1:Event) : void
      {
         this.dispatchEvent(new Event("ANIMATION_END"));
         this.m_content.removeEventListener("STOP",onFrameStop);
      }
      
      private function showMoveRight() : void
      {
         this.m_content.gotoAndPlay("moveRight");
      }
      
      private function showMoveDown() : void
      {
         this.m_content.gotoAndPlay("moveDown");
      }
      
      private function showQuestion() : void
      {
         this.m_content.gotoAndPlay("question");
      }
      
      private function showInverse() : void
      {
         this.m_content.gotoAndPlay("inverse");
      }
      
      private function showSoul() : void
      {
         this.m_content.gotoAndPlay("soul");
      }
      
      private function showSelect() : void
      {
         this.m_content.gotoAndPlay("selected");
      }
   }
}

