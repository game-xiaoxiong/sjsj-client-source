package func.awake.item
{
   import flash.display.MovieClip;
   
   public class AwakeContent implements IAwakeContent
   {
      
      protected var m_mcView:MovieClip;
      
      public function AwakeContent(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         setVisible(false);
         initView();
         updateView();
      }
      
      protected function initView() : void
      {
      }
      
      public function updateView() : void
      {
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_mcView.visible = param1;
      }
      
      public function onClosePanle(param1:Boolean) : void
      {
      }
   }
}

