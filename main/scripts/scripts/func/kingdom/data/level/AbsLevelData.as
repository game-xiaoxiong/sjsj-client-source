package func.kingdom.data.level
{
   public class AbsLevelData
   {
      
      private var m_building:int;
      
      private var m_level:int;
      
      private var m_costArr:Array;
      
      private var m_costDesc:String;
      
      private var m_param1:int;
      
      private var m_eggTime:int;
      
      public function AbsLevelData(param1:Object)
      {
         var _loc3_:Array = null;
         super();
         m_building = param1["Building"];
         m_level = param1["StartLevel"];
         m_param1 = param1["Param1"];
         m_eggTime = param1["EggsTIme"];
         var _loc4_:String = String(param1["Cost"]);
         var _loc5_:Array = _loc4_.split(";");
         m_costArr = [];
         m_costDesc = "";
         for each(var _loc2_:String in _loc5_)
         {
            if(_loc2_ == "")
            {
               continue;
            }
            _loc3_ = _loc2_.split(",");
            m_costArr[int(_loc3_[0])] = int(_loc3_[1]);
            switch(int(_loc3_[0]))
            {
               case 34:
                  m_costDesc += "<p>肉块:" + int(_loc3_[1]) + "</p>";
                  break;
               case 33:
                  m_costDesc += "<p>石料:" + int(_loc3_[1]) + "</p>";
                  break;
               case 36:
                  m_costDesc += "<p>神军石:" + int(_loc3_[1]) + "</p>";
                  break;
               case 30049:
                  m_costDesc += "<p>好友捐赠石料:" + int(_loc3_[1]) + "</p>";
            }
         }
      }
      
      public function get building() : int
      {
         return m_building;
      }
      
      public function get level() : int
      {
         return m_level;
      }
      
      public function get costArr() : Array
      {
         return m_costArr;
      }
      
      public function get costDesc() : String
      {
         return m_costDesc;
      }
      
      public function get param1() : int
      {
         return m_param1;
      }
      
      public function get eggTime() : int
      {
         return m_eggTime;
      }
   }
}

