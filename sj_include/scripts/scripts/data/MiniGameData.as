package data
{
   public class MiniGameData
   {
      
      private static var g_instance:MiniGameData;
      
      private var m_finalScore:int;
      
      private var m_combos:int;
      
      public function MiniGameData()
      {
         super();
      }
      
      public static function getInstance() : MiniGameData
      {
         if(g_instance == null)
         {
            g_instance = new MiniGameData();
         }
         return g_instance;
      }
      
      public function get combos() : int
      {
         return this.m_combos;
      }
      
      public function set combos(param1:int) : void
      {
         this.m_combos = param1;
      }
      
      public function get finalScore() : int
      {
         return this.m_finalScore;
      }
      
      public function set finalScore(param1:int) : void
      {
         this.m_finalScore = param1;
      }
   }
}

