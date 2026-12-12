package render.role
{
   public class HiddenParts
   {
      
      private var m_hiddenByInfo:Array;
      
      private var m_rootPointArr:Array;
      
      public function HiddenParts()
      {
         super();
      }
      
      public function clear() : void
      {
         this.m_hiddenByInfo = [];
         var _loc1_:int = 0;
         while(_loc1_ < 10)
         {
            this.m_hiddenByInfo[_loc1_] = new HiddenPartInfo(_loc1_);
            _loc1_++;
         }
      }
      
      public function setHiddenPart(param1:int, param2:Array) : void
      {
         var _loc5_:HiddenPartInfo = null;
         var _loc3_:HiddenPartInfo = this.m_hiddenByInfo[param1];
         _loc3_.hiddenArray = param2;
         var _loc4_:int = 0;
         while(_loc4_ < param2.length)
         {
            _loc5_ = this.m_hiddenByInfo[param2[_loc4_]];
            _loc5_.hiddenType = 0;
            _loc5_.hiddenByArray.push(param1);
            _loc4_++;
         }
      }
      
      private function getRootPoint() : void
      {
         var _loc3_:HiddenPartInfo = null;
         this.m_rootPointArr = [];
         var _loc1_:int = 0;
         while(_loc1_ < this.m_hiddenByInfo.length)
         {
            _loc3_ = this.m_hiddenByInfo[_loc1_];
            if(_loc3_.hiddenType == 1)
            {
               this.m_rootPointArr.push(_loc1_);
            }
            _loc1_++;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.m_rootPointArr.length)
         {
            this.markOnePoint(this.m_rootPointArr[_loc2_]);
            _loc2_++;
         }
      }
      
      private function markOnePoint(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:HiddenPartInfo = this.m_hiddenByInfo[param1];
         if(Boolean(_loc2_))
         {
            if(_loc2_.hiddenType == 0)
            {
               _loc2_.hiddenType = this.checkOnePointCanSee(_loc2_);
            }
            if(_loc2_.hiddenType > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.hiddenArray.length)
               {
                  this.markOnePoint(_loc2_.hiddenArray[_loc3_]);
                  _loc3_++;
               }
            }
         }
      }
      
      private function checkOnePointCanSee(param1:HiddenPartInfo) : int
      {
         var _loc4_:HiddenPartInfo = null;
         var _loc2_:int = 1;
         var _loc3_:int = 0;
         while(_loc3_ < param1.hiddenByArray.length)
         {
            _loc4_ = this.m_hiddenByInfo[param1.hiddenByArray[_loc3_]];
            if(_loc4_.hiddenType == 0)
            {
               return 0;
            }
            if(_loc4_.hiddenType == 1)
            {
               _loc2_ = 2;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getHiddenParts() : Array
      {
         var _loc3_:HiddenPartInfo = null;
         this.getRootPoint();
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < this.m_hiddenByInfo.length)
         {
            _loc3_ = this.m_hiddenByInfo[_loc2_];
            if(_loc3_.hiddenType == 1)
            {
               _loc1_[_loc2_] = 0;
            }
            else
            {
               _loc1_[_loc2_] = 1;
            }
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

