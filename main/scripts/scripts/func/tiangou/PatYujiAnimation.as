package func.tiangou
{
   import animation.ITween;
   import cfg.Global;
   import com.utils.DisplayUtil;
   import control.TweenControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.ui.Mouse;
   import utils.baseAnimation.animationItem.AbsAnimationItem;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class PatYujiAnimation extends AbsAnimationItem implements ITween
   {
      
      private static const MOUSE_X_OFFSET:int = 40;
      
      private static const MOUSE_Y_OFFSET:int = 47;
      
      private var m_content:MovieClip;
      
      private var m_pat:MovieClip;
      
      private var m_yujiVec:Vector.<FlyYujiItem>;
      
      private var m_state:int = -1;
      
      private var m_count:int = 0;
      
      public function PatYujiAnimation(param1:DisplayObjectContainer)
      {
         super(param1);
      }
      
      override public function start() : void
      {
         m_state = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_PatYuji_Mc") as MovieClip;
         Mouse.hide();
         m_container.addChild(m_content);
         this.createYujiVec();
         m_pat = Global.g_ResourcesManager.getResForDisObj("Fla_Pat_Mc") as MovieClip;
         m_pat.gotoAndStop(1);
         m_pat.addEventListener("CHANGE",onPat);
         this.m_pat.x = Global.g_Stage.mouseX - 40;
         this.m_pat.y = Global.g_Stage.mouseY - 47;
         m_content.addChild(m_pat);
         TweenControl.getInstance().addTween(this);
         m_container.addEventListener("mouseMove",onMouseMove);
         m_container.addEventListener("mouseDown",onMouseDown);
      }
      
      private function createYujiVec() : void
      {
         var _loc1_:int = 0;
         var _loc4_:FlyYujiItem = null;
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         m_yujiVec = new Vector.<FlyYujiItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            _loc4_ = new FlyYujiItem(_loc1_);
            _loc2_ = new Point(1000 * Math.random(),300 + 200 * Math.random());
            _loc3_ = new Point(_loc2_.x,-40);
            _loc4_.startFly(_loc2_,_loc3_);
            _loc4_.addEventListener("STOP",onItemStop);
            this.m_content.addChild(_loc4_);
            m_yujiVec.push(_loc4_);
            _loc1_++;
         }
      }
      
      private function onItemStop(param1:AnimationEvent) : void
      {
         m_count = m_count + 1;
         var _loc2_:FlyYujiItem = param1.target as FlyYujiItem;
         if(_loc2_.parent)
         {
            this.m_content.removeChild(_loc2_);
         }
         _loc2_.removeEventListener("STOP",onItemStop);
         this.m_yujiVec[_loc2_.index] = null;
         if(m_count >= 9)
         {
            onStop(null);
         }
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         this.m_pat.x = param1.stageX - 40;
         this.m_pat.y = param1.stageY - 47;
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         m_pat.gotoAndPlay(1);
      }
      
      private function onPat(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:FlyYujiItem = null;
         _loc3_ = m_yujiVec.length - 1;
         while(_loc3_ >= 0)
         {
            if(_loc3_ != 0)
            {
               _loc2_ = m_yujiVec[_loc3_];
               if(_loc2_ && _loc2_.checkHit(new Point(this.m_pat.x + 40,this.m_pat.y + 47)))
               {
                  break;
               }
            }
            _loc3_--;
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         if(m_state == 0)
         {
            _loc2_ = 0;
            for each(var _loc3_:FlyYujiItem in m_yujiVec)
            {
               if(_loc3_)
               {
                  _loc3_.refresh(param1);
                  if(_loc3_.state == 0)
                  {
                     _loc2_++;
                  }
               }
            }
            if(_loc2_ == 0)
            {
               m_state = 1;
            }
         }
         else if(m_state == 1)
         {
            (m_content["fla_mcHint"] as MovieClip).stop();
            (m_content["fla_mcHint"] as MovieClip).visible = false;
         }
      }
      
      override public function destroy() : void
      {
         if(!m_container)
         {
            return;
         }
         Mouse.show();
         DisplayUtil.stop(m_content);
         m_container.removeChild(m_content);
         m_container.removeEventListener("mouseMove",onMouseMove);
         m_container.removeEventListener("mouseDown",onMouseDown);
         TweenControl.getInstance().removeTween(this);
         super.destroy();
      }
   }
}

