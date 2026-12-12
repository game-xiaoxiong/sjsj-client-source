package data.mentalMethod
{
   import utils.StringUtil;
   
   public class MentalMethodStrenthenXmlData
   {
      
      private var m_lv:int;
      
      private var m_rate:Number;
      
      private var m_failRate:Number;
      
      private var m_phase:int;
      
      private var m_strenthenCost:Array = [];
      
      private var m_brokenCost:Array = [];
      
      private var m_suitAttr:Array = [];
      
      public function MentalMethodStrenthenXmlData()
      {
         super();
      }
      
      public function get lv() : int
      {
         return this.m_lv;
      }
      
      public function get rate() : Number
      {
         return this.m_rate;
      }
      
      public function get failRate() : Number
      {
         return this.m_failRate;
      }
      
      public function get phase() : int
      {
         return this.m_phase;
      }
      
      public function get strenthenCost() : Array
      {
         return this.m_strenthenCost;
      }
      
      public function get brokenCost() : Array
      {
         return this.m_brokenCost;
      }
      
      public function get suitAttr() : Array
      {
         return this.m_suitAttr;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_lv = int(param1["lv"]);
         this.m_rate = Number(param1["lvProp"]);
         this.m_failRate = Number(param1["ProbUpFail"]);
         this.m_phase = int(param1["Slot"]);
         this.m_strenthenCost = StringUtil.extractStringToArrayArr(param1["LvUpCost"]);
         if(param1["CrossLvcost"] != "")
         {
            this.m_brokenCost = StringUtil.extractStringToArrayArr(param1["CrossLvcost"]);
         }
         if(param1["SuitAttr"] != "")
         {
            this.m_suitAttr = StringUtil.extractStringToArray(param1["SuitAttr"],";");
         }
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

