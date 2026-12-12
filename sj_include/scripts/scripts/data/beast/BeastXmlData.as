package data.beast
{
   import utils.StringUtil;
   
   public class BeastXmlData
   {
      
      private var m_id:int;
      
      private var m_skillId:int;
      
      private var m_element:int;
      
      private var m_startParam:Array;
      
      private var m_attrInt:Array;
      
      private var m_monId:int;
      
      private var m_scalePosition:Array = [1,0,0];
      
      public function BeastXmlData()
      {
         super();
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get skillId() : int
      {
         return this.m_skillId;
      }
      
      public function get element() : int
      {
         return this.m_element;
      }
      
      public function get startParam() : Array
      {
         return this.m_startParam;
      }
      
      public function get attrInt() : Array
      {
         return this.m_attrInt;
      }
      
      public function get monId() : int
      {
         return this.m_monId;
      }
      
      public function get scalePosition() : Array
      {
         return this.m_scalePosition;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_id = int(param1["Id"]);
         this.m_skillId = int(param1["SkillId"]);
         this.m_monId = int(param1["MonId"]);
         this.m_element = int(param1["Element"]);
         if(param1["ScalePosition"] != "")
         {
            this.m_scalePosition = this.ToNumberArray(param1["ScalePosition"]);
         }
         this.m_startParam = this.ToNumberArray(param1["StartParam"]);
         StringUtil.extractStringToIntArray(param1["StartParam"],";");
         this.m_attrInt = this.ToNumberArray(param1["Int"]);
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

