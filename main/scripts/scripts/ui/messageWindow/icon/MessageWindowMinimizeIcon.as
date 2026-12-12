package ui.messageWindow.icon
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.tip.ITipable;
   import control.tip.TipControl;
   import control.ui.ChatMessageControl;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import func.orbmentGuide.OrbmentGuideControl;
   
   public class MessageWindowMinimizeIcon extends Sprite implements ITween, ITipable
   {
      
      private static const SHINING_TIME:int = 2000;
      
      private var m_name:String;
      
      private var m_icon:MovieClip;
      
      private var m_sex:int;
      
      private var m_shining:Boolean;
      
      private var m_shining_time:int;
      
      private var m_roleId:int;
      
      public function MessageWindowMinimizeIcon(param1:String, param2:int, param3:int)
      {
         super();
         this.m_name = param1;
         this.m_sex = param2;
         this.m_shining = false;
         this.m_roleId = param3;
         this.init();
      }
      
      private static function getResBySex(param1:int) : String
      {
         if(param1 == 1)
         {
            return "Friend_Res_PrivateChatMale";
         }
         return "Friend_Res_PrivateChatFemale";
      }
      
      public function startShining() : void
      {
         m_icon.play();
      }
      
      private function init() : void
      {
         var _loc1_:String = getResBySex(this.m_sex);
         this.m_icon = Global.g_ResourcesManager.getResForDisObj(_loc1_) as MovieClip;
         this.m_icon.gotoAndStop(1);
         this.addChild(this.m_icon);
         this.buttonMode = true;
         this.addEventListener("mouseOver",onMouseOver);
         this.addEventListener("mouseOut",onMouseOut);
         this.addEventListener("click",onClick);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         TipControl.getInstance().showTip(this);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         TipControl.getInstance().hideTip();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(OrbmentGuideControl.isInGuide)
         {
            return;
         }
         m_icon.gotoAndStop(1);
         param1.stopPropagation();
         ChatMessageControl.getInstance().maximizeWindow(this.m_name,this.m_roleId);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         m_icon.stop();
      }
      
      public function get tipWidth() : int
      {
         return 0;
      }
      
      public function get textXY() : Point
      {
         return null;
      }
      
      public function get tipContent() : String
      {
         return this.m_name;
      }
      
      public function get tipImgs() : Array
      {
         return null;
      }
      
      public function get target() : DisplayObject
      {
         return this;
      }
      
      public function get direction() : int
      {
         return 1;
      }
      
      public function get delay() : int
      {
         return 300;
      }
      
      public function get isDynamic() : Boolean
      {
         return false;
      }
      
      public function get tipType() : int
      {
         return 0;
      }
   }
}

