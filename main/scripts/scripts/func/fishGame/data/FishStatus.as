package func.fishGame.data
{
   public class FishStatus
   {
      
      private var m_fishId:int;
      
      private var m_x:int;
      
      private var m_y:int;
      
      private var m_dir:int;
      
      public function FishStatus(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         this.m_fishId = param1;
         this.m_x = param2;
         this.m_y = param3;
         this.m_dir = param4;
      }
      
      public function get dir() : int
      {
         return m_dir;
      }
      
      public function get y() : int
      {
         return m_y;
      }
      
      public function get x() : int
      {
         return m_x;
      }
      
      public function get fishId() : int
      {
         return m_fishId;
      }
   }
}

