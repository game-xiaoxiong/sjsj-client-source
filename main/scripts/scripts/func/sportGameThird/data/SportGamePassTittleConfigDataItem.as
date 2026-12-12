package func.sportGameThird.data
{
   public class SportGamePassTittleConfigDataItem
   {
      
      private var m_idTittle:int;
      
      private var m_strDesc:String;
      
      private var m_iTittleType:int;
      
      private var m_iScore:int;
      
      private var m_iSportsNation:int;
      
      private var m_iTopNum:int;
      
      public function SportGamePassTittleConfigDataItem(param1:Object)
      {
         super();
         m_idTittle = param1["TitleID"];
         m_strDesc = param1["Desc"];
         m_iTittleType = param1["TitleType"];
         m_iScore = param1["SportsScore"];
         m_iSportsNation = param1["SportsNation"];
         m_iTopNum = param1["SportsNationMaxCnt"];
      }
      
      public function get TittleID() : int
      {
         return m_idTittle;
      }
      
      public function get Desc() : String
      {
         return m_strDesc;
      }
      
      public function get TittleType() : int
      {
         return m_iTittleType;
      }
      
      public function get SportsScore() : int
      {
         return m_iScore;
      }
      
      public function get SportsNation() : int
      {
         return m_iSportsNation;
      }
      
      public function get SportsNaxtionMaxCnt() : int
      {
         return m_iTopNum;
      }
   }
}

