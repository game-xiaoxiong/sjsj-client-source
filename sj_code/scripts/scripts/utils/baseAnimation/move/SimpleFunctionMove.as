package utils.baseAnimation.move
{
   import flash.display.DisplayObject;
   
   public class SimpleFunctionMove implements IMove
   {
      
      private var m_function:Function;
      
      private var m_param:Object;
      
      public function SimpleFunctionMove(param1:Function, param2:Object = null)
      {
         super();
         this.m_param = param2;
         this.m_function = param1;
      }
      
      public function refresh(param1:int, param2:DisplayObject) : Boolean
      {
         var _loc3_:MoveInfo = null;
         if(Boolean(this.m_param))
         {
            _loc3_ = this.m_function(param1,this.m_param);
         }
         else
         {
            _loc3_ = this.m_function(param1);
         }
         param2.x = _loc3_.x;
         param2.y = _loc3_.y;
         return _loc3_.isComplete;
      }
   }
}

