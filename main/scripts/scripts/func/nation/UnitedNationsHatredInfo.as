package func.nation
{
   public class UnitedNationsHatredInfo
   {
      
      private var m_nationId:int;
      
      private var m_hatredList:Array;
      
      private var m_isHate:Array;
      
      private var m_desc:String;
      
      public function UnitedNationsHatredInfo(param1:Object)
      {
         var _loc3_:String = null;
         super();
         m_nationId = param1.NationId;
         var _loc2_:Array = String(param1.HatredList).split(",");
         m_hatredList = [];
         m_isHate = [];
         for each(_loc3_ in _loc2_)
         {
            if(int(_loc3_) != 0)
            {
               m_hatredList.push(int(_loc3_));
               m_isHate[int(_loc3_)] = true;
            }
         }
         m_desc = param1.Desc;
      }
      
      public function get describe() : String
      {
         return this.m_desc;
      }
      
      public function get hatredList() : Array
      {
         return this.m_hatredList;
      }
      
      public function isHate(param1:int) : Boolean
      {
         return this.m_isHate[param1];
      }
   }
}

