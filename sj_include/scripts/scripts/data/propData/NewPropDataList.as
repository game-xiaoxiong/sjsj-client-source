package data.propData
{
   public class NewPropDataList
   {
      
      private static var m_propList:PropList = new PropList();
      
      public function NewPropDataList()
      {
         super();
      }
      
      public static function get g_propList() : PropList
      {
         return m_propList;
      }
   }
}

