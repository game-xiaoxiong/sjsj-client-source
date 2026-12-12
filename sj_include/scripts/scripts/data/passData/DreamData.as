package data.passData
{
   public class DreamData
   {
      
      public var id:int;
      
      public var name:String;
      
      private var _passListStr:String;
      
      private var _passLimitStr:String;
      
      private var _passLimitList:Array;
      
      private var _passList:Array;
      
      public var HostNpc:int;
      
      public var backGround:String;
      
      public var enable:int;
      
      public function DreamData()
      {
         super();
      }
      
      public function getPassIndex(param1:int) : int
      {
         var _loc2_:int = 0;
         param1 = int(Math.floor(param1 / 10));
         var _loc3_:int = 0;
         while(_loc3_ < this._passList.length)
         {
            _loc2_ = this.id * 100 + this._passList[_loc3_];
            if(param1 == _loc2_)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return -1;
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function get passList() : Array
      {
         return this._passList;
      }
      
      public function get passLimit() : Array
      {
         return this._passLimitList;
      }
      
      public function set passListStr(param1:String) : void
      {
         this._passListStr = param1;
         this._passList = this.ToNumberArray(this._passListStr);
      }
      
      public function set passLimitStr(param1:String) : void
      {
         this._passLimitStr = param1;
         this._passLimitList = this.ToNumberArray(param1);
      }
   }
}

