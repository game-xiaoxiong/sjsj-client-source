package wx.validation
{
   import flash.events.TextEvent;
   import flash.utils.ByteArray;
   import wx.component.supportClasses.TextBase;
   
   public class StringValidation
   {
      
      private var m_buffer:ByteArray;
      
      private var _target:TextBase;
      
      private var _maxSize:int;
      
      public function StringValidation()
      {
         super();
         this.m_buffer = new ByteArray();
      }
      
      public function get target() : TextBase
      {
         return this._target;
      }
      
      public function set target(param1:TextBase) : void
      {
         if(!param1)
         {
            this._target.removeEventListener(TextEvent.TEXT_INPUT,this.inputHandler);
         }
         this._target = param1;
         if(Boolean(this._target))
         {
            this._target.addEventListener(TextEvent.TEXT_INPUT,this.inputHandler);
         }
      }
      
      public function get maxSize() : int
      {
         return this._maxSize;
      }
      
      public function set maxSize(param1:int) : void
      {
         this._maxSize = param1;
      }
      
      private function chekInputSize(param1:String) : Boolean
      {
         this.m_buffer.writeMultiByte(param1,"gb2312");
         if(this.m_buffer.length <= this.maxSize)
         {
            this.m_buffer.clear();
            this.m_buffer.position = 0;
            return true;
         }
         this.m_buffer.clear();
         this.m_buffer.position = 0;
         return false;
      }
      
      private function inputHandler(param1:TextEvent) : void
      {
         var _loc2_:TextBase = TextBase(param1.currentTarget);
         var _loc3_:String = _loc2_.text;
         var _loc4_:String = param1.text;
         if(_loc4_.charCodeAt(0) > 255)
         {
            if(this.chekInputSize(_loc3_) == false)
            {
               param1.preventDefault();
               _loc2_.text = _loc3_.substr(0,_loc3_.length - _loc4_.length);
            }
         }
         else if(this.chekInputSize(_loc3_ + _loc4_) == false)
         {
            param1.preventDefault();
         }
      }
   }
}

