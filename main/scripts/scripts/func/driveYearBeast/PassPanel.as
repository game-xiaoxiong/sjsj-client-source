package func.driveYearBeast
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   
   public class PassPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_btnPass1:SimpleButton;
      
      private var m_btnPass2:SimpleButton;
      
      private var m_btnPass3:SimpleButton;
      
      public function PassPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function initUI() : void
      {
         m_btnPass1 = m_content["fla_btnPass1"];
         m_btnPass1.addEventListener("click",onGo1);
         m_btnPass2 = m_content["fla_btnPass2"];
         m_btnPass2.addEventListener("click",onGo2);
         m_btnPass3 = m_content["fla_btnPass3"];
         m_btnPass3.addEventListener("click",onGo3);
      }
      
      public function update() : void
      {
      }
      
      private function onGo1(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(200941);
         DriveYearBeastControl.getInstance().closePanel();
      }
      
      private function onGo2(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(182042);
         DriveYearBeastControl.getInstance().closePanel();
      }
      
      private function onGo3(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(182052);
         DriveYearBeastControl.getInstance().closePanel();
      }
   }
}

