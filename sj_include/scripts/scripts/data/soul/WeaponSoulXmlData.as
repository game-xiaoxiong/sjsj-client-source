package data.soul
{
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class WeaponSoulXmlData
   {
      
      private var m_iLevel:int;
      
      private var m_dicCost:Dictionary;
      
      private var m_arrDestParam:Array;
      
      private var m_arrLowParam:Array;
      
      private var m_arrBaseParam:Array;
      
      public function WeaponSoulXmlData()
      {
         super();
         this.m_dicCost = new Dictionary();
      }
      
      public function get level() : int
      {
         return this.m_iLevel;
      }
      
      public function get destParam() : Array
      {
         return this.m_arrDestParam;
      }
      
      public function get lowParam() : Array
      {
         return this.m_arrLowParam;
      }
      
      public function get baseParam() : Array
      {
         return this.m_arrBaseParam;
      }
      
      public function getCost(param1:int) : Array
      {
         return this.m_dicCost[param1];
      }
      
      public function parseXML(param1:Object) : void
      {
         var _loc2_:Array = null;
         this.m_iLevel = int(param1["Level"]);
         this.m_arrDestParam = StringUtil.extractStringToArray(param1["DestParam"],";");
         this.m_arrLowParam = StringUtil.extractStringToArray(param1["LowParam"],";");
         this.m_arrBaseParam = StringUtil.extractStringToArray(param1["BaseParam"],";");
         var _loc3_:int = 1;
         while(_loc3_ <= 5)
         {
            _loc2_ = StringUtil.extractStringToArrayInArray(param1["Cost" + _loc3_]);
            this.m_dicCost[_loc3_] = _loc2_;
            _loc3_++;
         }
      }
   }
}

