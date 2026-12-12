package func.expedTreeman.task
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.expedTreeman.ExpedTreemanControl;
   
   public class ExpedTreeTreasureBox
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnGet:SimpleButton;
      
      private var m_mcGot:MovieClip;
      
      private var m_mcNotGet:MovieClip;
      
      public function ExpedTreeTreasureBox(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      public function getContent() : MovieClip
      {
         return m_content;
      }
      
      private function initName() : void
      {
         m_btnGet = m_content["fla_btnGet"] as SimpleButton;
         m_mcGot = m_content["fla_mcGot"] as MovieClip;
         m_mcNotGet = m_content["fla_mcNotGet"] as MovieClip;
      }
      
      public function abs_addInit() : void
      {
         m_btnGet.addEventListener("click",onGet);
      }
      
      public function abs_removeInit() : void
      {
         m_btnGet.removeEventListener("click",onGet);
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         ExpedTreemanControl.getInatance().requestReward(m_index);
      }
      
      public function set status(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_btnGet.visible = true;
               m_mcGot.visible = false;
               m_mcNotGet.visible = false;
               break;
            case 1:
               m_btnGet.visible = false;
               m_mcGot.visible = true;
               m_mcNotGet.visible = false;
               break;
            default:
               m_btnGet.visible = false;
               m_mcGot.visible = false;
               m_mcNotGet.visible = true;
         }
      }
   }
}

