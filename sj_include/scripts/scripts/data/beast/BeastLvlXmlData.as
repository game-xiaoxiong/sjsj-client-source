package data.beast
{
   import utils.StringUtil;
   
   public class BeastLvlXmlData
   {
      
      private var m_Level:int;
      
      private var m_costParam:Array;
      
      private var m_breakCostParam:Array;
      
      private var m_exp:int;
      
      public function BeastLvlXmlData()
      {
         super();
      }
      
      public function get level() : int
      {
         return this.m_Level;
      }
      
      public function get exp() : int
      {
         return this.m_exp;
      }
      
      public function get breakCostParam() : Array
      {
         return this.m_breakCostParam;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_Level = int(param1["Level"]);
         this.m_exp = int(param1["Exp"]);
         this.m_breakCostParam = StringUtil.extractStringToArrayInArray(param1["BreakthroughCost"]);
      }
   }
}

