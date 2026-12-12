package func.testQuestion.ui
{
   import flash.display.MovieClip;
   
   public class FinishUI
   {
      
      private var m_content:MovieClip;
      
      public function FinishUI(param1:MovieClip)
      {
         super();
         m_content = param1;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

