package data.equip
{
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   
   public class SynthList
   {
      
      public var target:PropBaseData;
      
      public var heapNum:int;
      
      public var price:int;
      
      public var ruleId:int;
      
      private var m_stuff:Array;
      
      public function SynthList()
      {
         super();
      }
      
      public function set stuff(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:ItemGroup = null;
         this.m_stuff = new Array();
         _loc2_ = param1.split(";");
         for each(param1 in _loc2_)
         {
            _loc3_ = new ItemGroup();
            _loc3_.data = param1;
            this.m_stuff.push(_loc3_);
         }
      }
      
      public function getStuff() : Array
      {
         return this.m_stuff;
      }
      
      public function updateStuff(param1:Dictionary) : void
      {
         var _loc2_:ItemGroup = null;
         var _loc3_:int = 0;
         for each(_loc2_ in this.m_stuff)
         {
            _loc2_.updateItemNum(param1);
         }
         _loc3_ = 999;
         for each(_loc2_ in this.m_stuff)
         {
            if(_loc2_.groupNum < _loc3_)
            {
               _loc3_ = _loc2_.groupNum;
            }
         }
         this.target.curHeapNum = _loc3_ * this.heapNum;
      }
   }
}

