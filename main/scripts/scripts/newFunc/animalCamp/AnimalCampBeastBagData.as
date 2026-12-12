package newFunc.animalCamp
{
   public class AnimalCampBeastBagData
   {
      
      private var m_id:int;
      
      private var m_index:int;
      
      private var m_uid:String;
      
      private var m_num:int;
      
      private var m_quality:int;
      
      private var m_qualityId:int;
      
      public function AnimalCampBeastBagData()
      {
         super();
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
      
      public function get qualityId() : int
      {
         return m_qualityId;
      }
      
      public function set qualityId(param1:int) : void
      {
         m_qualityId = param1;
      }
      
      public function get quality() : int
      {
         return m_quality;
      }
      
      public function set quality(param1:int) : void
      {
         m_quality = param1;
      }
      
      public function get num() : int
      {
         return m_num;
      }
      
      public function set num(param1:int) : void
      {
         m_num = param1;
      }
      
      public function get uid() : String
      {
         return m_uid;
      }
      
      public function set uid(param1:String) : void
      {
         m_uid = param1;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function set index(param1:int) : void
      {
         m_index = param1;
      }
   }
}

