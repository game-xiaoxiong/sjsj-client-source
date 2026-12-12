package data.mentalMethod
{
   import utils.StringUtil;
   
   public class MentalMethodXmlData
   {
      
      private var m_id:int;
      
      private var m_slotId:int;
      
      private var m_rareEffect:Array;
      
      private var m_entriesList:Array;
      
      public function MentalMethodXmlData()
      {
         super();
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get slotId() : int
      {
         return this.m_slotId;
      }
      
      public function get rareEffect() : Array
      {
         return this.m_rareEffect;
      }
      
      public function get entriesList() : Array
      {
         return this.m_entriesList;
      }
      
      public function getQualityRate(param1:int) : Number
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_rareEffect.length)
         {
            _loc3_ = this.m_rareEffect[_loc2_];
            if(Boolean(int(_loc3_[0] == param1)))
            {
               return Number(_loc3_[1]);
            }
            _loc2_++;
         }
         return 0;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_id = int(param1["Id"]);
         this.m_slotId = int(param1["Slot"]);
         this.m_rareEffect = StringUtil.extractStringToNumberInArray(param1["RareEffect"]);
         this.m_entriesList = StringUtil.extractStringToNumberInArray(param1["EntriesList"]);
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

