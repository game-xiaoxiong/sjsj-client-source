package render.sceneEffect
{
   import flash.utils.*;
   
   public class AnimMovie extends Movie
   {
      
      private var m_frames:int = 0;
      
      private var m_id:int = 0;
      
      private var m_delay:uint = 0;
      
      private var m_speedX:Number = 0;
      
      private var m_speedY:Number = 0;
      
      private var m_duration:int = 0;
      
      private var m_lifeMode:int = 0;
      
      private var m_rotation:int = 0;
      
      private var m_lockDir:Boolean = false;
      
      public var strong:Boolean = false;
      
      private var m_funHand:int = 0;
      
      public function AnimMovie(param1:int)
      {
         super();
         m_id = param1;
      }
      
      override public function Init(param1:XMLList, param2:Function) : void
      {
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc14_:Array = null;
         var _loc13_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc3_:XMLList = param1.copy();
         super.Init(_loc3_,param2);
         m_frames = _loc3_.@fNum || 0;
         var _loc8_:XMLList = _loc3_.move;
         this.m_delay = _loc8_.@delay || 0;
         this.m_speedX = _loc8_.@speedX || 0;
         this.m_speedY = _loc8_.@speedY || 0;
         this.m_duration = _loc8_.@duration || 0;
         this.m_lifeMode = _loc8_.@lifeMode || 0;
         this.m_lockDir = _loc8_.@lockDir.toString() == "true";
         var _loc9_:String = _loc8_.@rotation;
         if(_loc9_.length > 0)
         {
            _loc7_ = _loc9_.split(",");
            _loc4_ = 0;
            if(_loc7_.length == 1)
            {
               _loc4_ = int(_loc7_[0]);
            }
            else if(_loc7_.length > 1)
            {
               _loc5_ = int(_loc7_[0]);
               _loc10_ = int(_loc7_[1]);
               _loc4_ = Math.random() * Math.abs(_loc10_ - _loc5_) + Math.min(_loc5_,_loc10_);
            }
            this.m_rotation = _loc4_ * Dir;
            rotation = this.m_rotation;
         }
         var _loc6_:String = _loc8_.@scale;
         if(_loc6_.length > 0)
         {
            _loc14_ = _loc6_.split(",");
            _loc13_ = 1;
            if(_loc14_.length == 1)
            {
               _loc13_ = Number(_loc14_[0]);
            }
            else if(_loc14_.length > 1)
            {
               _loc12_ = Number(_loc14_[0]);
               _loc11_ = Number(_loc14_[1]);
               _loc13_ = Math.random() * Math.abs(_loc12_ - _loc11_) + Math.min(_loc12_,_loc11_);
            }
            this.scaleX = this.scaleY = _loc13_;
         }
         if(this.m_delay > 0 && this.m_duration > 0)
         {
            clearInterval(this.m_funHand);
            this.m_funHand = setInterval(this.renderPosition,50);
         }
      }
      
      private function renderPosition() : void
      {
         if(m_frames >= 0)
         {
            x += m_speedX;
            y += m_speedY;
            Action = m_id;
            if(strong)
            {
               scaleX *= 2;
               scaleY *= 2;
            }
            if(m_lockDir)
            {
               Dir = 1;
            }
            rotation = m_rotation * Dir;
            render(50);
            m_frames = m_frames - 1;
         }
         else
         {
            clearInterval(m_funHand);
            if(parent)
            {
               parent.removeChild(this);
            }
         }
      }
   }
}

