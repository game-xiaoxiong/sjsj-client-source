package func.yecha.data
{
   public class YechaTittleConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_idPass:int;
      
      private var m_iScore:uint;
      
      private var m_strDesc:String;
      
      private var m_titleType:int;
      
      private var m_sportScore:int;
      
      private var m_sportNation:int;
      
      private var m_maxNum:int;
      
      public function YechaTittleConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["TitleID"];
         m_idPass = param1["PassID"];
         m_iScore = param1["Score"];
         m_strDesc = param1["Desc"];
         m_titleType = param1["TitleType"];
         m_sportScore = param1["SportsScore"];
         m_sportNation = param1["SportsNation"];
         m_maxNum = param1["SportsNationMaxCnt"];
      }
      
      public function get maxNum() : int
      {
         return m_maxNum;
      }
      
      public function get sportNation() : int
      {
         return m_sportNation;
      }
      
      public function get sportScore() : int
      {
         return m_sportScore;
      }
      
      public function get titleType() : int
      {
         return m_titleType;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get passId() : int
      {
         return m_idPass;
      }
      
      public function get score() : uint
      {
         return m_iScore;
      }
      
      public function get desc() : String
      {
         return m_strDesc;
      }
   }
}

