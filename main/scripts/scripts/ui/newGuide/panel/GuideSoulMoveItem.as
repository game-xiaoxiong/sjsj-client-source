package ui.newGuide.panel
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class GuideSoulMoveItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcSoulImageBtn:MovieClip;
      
      private var m_mcThreeSoulImage:MovieClip;
      
      private var m_mcSoulName:MovieClip;
      
      private var m_index:int;
      
      private var m_state:int;
      
      public function GuideSoulMoveItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_index = param2;
         this.m_content = param1;
         initName();
         this.m_content.mouseEnabled = false;
         this.state = 0;
      }
      
      private function initName() : void
      {
         m_mcSoulImageBtn = m_content["fla_mcSoulImageBtn"] as MovieClip;
         m_mcThreeSoulImage = m_content["fla_mcSoulImageBtn"]["fla_mcThreeSoulImage"] as MovieClip;
         m_mcSoulName = m_content["fla_mcSoulName"] as MovieClip;
         this.m_mcThreeSoulImage.gotoAndStop(this.m_index);
         this.m_mcSoulName.gotoAndStop(this.m_index);
         this.m_mcSoulImageBtn.addEventListener("click",onMouseClick);
         this.m_mcSoulImageBtn.addEventListener("mouseOver",onMouseOver);
         this.m_mcSoulImageBtn.addEventListener("mouseOut",onMouseOut);
         m_mcSoulImageBtn.buttonMode = true;
         this.m_content.addEventListener("STOP",onAnimationStop);
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         if(this.m_state != 0)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("GUIDE_SOUL_SELECT_SELECT_SOUL",this.m_index));
         }
      }
      
      public function get state() : int
      {
         return this.m_state;
      }
      
      public function set state(param1:int) : void
      {
         this.m_state = param1;
         if(this.m_state == 0)
         {
            this.m_mcSoulImageBtn.gotoAndStop(3);
         }
         else
         {
            this.m_mcSoulImageBtn.gotoAndStop(1);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(this.m_state != 0)
         {
            this.m_mcSoulImageBtn.gotoAndStop(2);
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(this.m_state != 0)
         {
            this.m_mcSoulImageBtn.gotoAndStop(1);
         }
      }
      
      public function toMiddle() : void
      {
         if(this.state == 1)
         {
            this.leftToMiddle();
         }
         else
         {
            if(this.state != 2)
            {
               throw new Error("动画已经在中间了");
            }
            this.rightToMiddle();
         }
      }
      
      public function toLeft() : void
      {
         if(this.state == 0)
         {
            this.middleToLeft();
            return;
         }
         throw new Error("动画不在中间");
      }
      
      public function toRight() : void
      {
         if(this.state == 0)
         {
            this.middleToRight();
            return;
         }
         throw new Error("动画不在中间");
      }
      
      private function standMiddle() : void
      {
         this.m_content.mouseChildren = false;
         this.m_content.gotoAndPlay("standMiddle");
         this.state = 0;
      }
      
      private function middleToLeft() : void
      {
         this.m_content.mouseChildren = false;
         this.m_content.gotoAndPlay("middleToLeft");
         this.state = 1;
      }
      
      private function leftToMiddle() : void
      {
         this.m_content.mouseChildren = false;
         this.m_content.gotoAndPlay("leftToMiddle");
         this.state = 0;
      }
      
      private function middleToRight() : void
      {
         this.m_content.mouseChildren = false;
         this.m_content.gotoAndPlay("middleToRight");
         this.state = 2;
      }
      
      private function rightToMiddle() : void
      {
         this.m_content.mouseChildren = false;
         this.m_content.gotoAndPlay("rightToMiddle");
         this.state = 0;
      }
      
      private function onAnimationStop(param1:Event) : void
      {
         this.m_content.mouseChildren = true;
      }
   }
}

