package data.mentalMethod
{
   import utils.StringUtil;
   
   public class MentalMethodAttrXmlData
   {
      
      private var m_id:int;
      
      private var m_attr:String;
      
      private var m_name:String;
      
      private var m_type:int;
      
      private var m_initialValue:Number;
      
      private var m_growupValue:Array;
      
      private var m_percentage:Boolean;
      
      private var m_attrType:int;
      
      private var m_showSort:int;
      
      private var m_attrDesc:String;
      
      private var m_maxCon:int;
      
      private var m_valueK:Number;
      
      private var m_valueA:Number;
      
      private var m_valueB:Number;
      
      private var m_checkValue:Number;
      
      private var m_scoreWeight:Number;
      
      public function MentalMethodAttrXmlData()
      {
         super();
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get maxCon() : int
      {
         return this.m_maxCon;
      }
      
      public function get attr() : String
      {
         return this.m_attr;
      }
      
      public function get name() : String
      {
         return this.m_name;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get initialValue() : Number
      {
         return this.m_initialValue;
      }
      
      public function get growupValue() : Array
      {
         return this.m_growupValue;
      }
      
      public function get percentage() : Boolean
      {
         return this.m_percentage;
      }
      
      public function get attrType() : int
      {
         return this.m_attrType;
      }
      
      public function get showSort() : int
      {
         return this.m_showSort;
      }
      
      public function get attrDesc() : String
      {
         return this.m_attrDesc;
      }
      
      public function get valueK() : Number
      {
         return this.m_valueK;
      }
      
      public function get valueA() : Number
      {
         return this.m_valueA;
      }
      
      public function get valueB() : Number
      {
         return this.m_valueB;
      }
      
      public function get checkValue() : Number
      {
         return this.m_checkValue;
      }
      
      public function get scoreWeight() : Number
      {
         return this.m_scoreWeight;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_id = int(param1["id"]);
         this.m_attrType = int(param1["AttrType"]);
         this.m_showSort = int(param1["ShowSort"]);
         this.m_attrDesc = param1["AttrDesc"];
         this.m_attr = param1["Attr"];
         this.m_name = param1["Name"];
         this.m_maxCon = int(param1["MaxCon"]);
         this.m_type = int(param1["Type"]);
         this.m_initialValue = Number(param1["InitialValue"]);
         this.m_valueK = Number(param1["ValueK"]);
         this.m_valueA = Number(param1["ValueA"]);
         this.m_valueB = Number(param1["ValueB"]);
         this.m_checkValue = Number(param1["CorrectThreshold"]);
         this.m_scoreWeight = Number(param1["ScoreWeight"]);
         this.m_growupValue = StringUtil.extractStringToNumberInArray(param1["GrowupValue"]);
         this.m_percentage = int(param1["Percentage"]) == 1;
      }
      
      public function getLvlGroupAddValue(param1:int) : Number
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc2_:Number = 1;
         if(param1 > 0)
         {
            _loc3_ = 1;
            _loc4_ = 1;
            _loc5_ = 0;
            while(_loc5_ < this.m_growupValue.length)
            {
               _loc6_ = this.m_growupValue[_loc5_];
               if(param1 <= _loc6_[0])
               {
                  _loc4_ = Math.pow(Number(_loc6_[1]),param1 - _loc3_);
                  _loc2_ *= _loc4_;
                  break;
               }
               _loc4_ = Math.pow(_loc6_[1],_loc6_[0] - _loc3_);
               _loc2_ *= _loc4_;
               _loc3_ = int(_loc6_[0]);
               _loc5_++;
            }
         }
         return _loc2_;
      }
   }
}

