package utils
{
   public class RandomCreator
   {
      
      private var m_vec:Vector.<Object>;
      
      public function RandomCreator()
      {
         super();
         this.m_vec = new Vector.<Object>();
      }
      
      public function addElement(param1:Object) : void
      {
         this.m_vec.push(param1);
      }
      
      public function getRandomArr(param1:int) : Array
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1 <= 0)
         {
            return [];
         }
         if(param1 > this.m_vec.length)
         {
            return [];
         }
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < param1)
         {
            _loc4_ = Math.random() * this.m_vec.length;
            _loc2_.push(this.m_vec[_loc4_]);
            this.m_vec.splice(_loc4_,1);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < param1)
         {
            this.m_vec.push(_loc2_[_loc3_]);
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

