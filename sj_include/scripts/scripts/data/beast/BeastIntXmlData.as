package data.beast
{
   public class BeastIntXmlData
   {
      
      private var m_id:int;
      
      private var m_rate:Number;
      
      public function BeastIntXmlData()
      {
         super();
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get rate() : Number
      {
         return this.m_rate;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_id = int(param1["Id"]);
         this.m_rate = Number(param1["ConvertRate"]);
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
   }
}

