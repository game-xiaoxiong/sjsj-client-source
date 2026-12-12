package func.tenguCity.ui
{
   import flash.display.MovieClip;
   
   public class TenguMoonUI
   {
      
      private var m_content:MovieClip;
      
      private var m_moonProgress:int;
      
      private var m_moonY:int;
      
      public function TenguMoonUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_moonY = m_content.y;
      }
      
      public function get content() : MovieClip
      {
         return m_content;
      }
      
      public function get moonProgress() : int
      {
         return m_moonProgress;
      }
      
      public function set moonProgress(param1:int) : void
      {
         m_moonProgress = param1;
         if(m_moonProgress == 100)
         {
            m_content.visible = false;
            return;
         }
         var _loc2_:int = 330 * m_moonProgress / 100;
         m_content.y = m_moonY - _loc2_;
      }
   }
}

