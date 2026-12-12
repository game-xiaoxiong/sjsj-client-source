package func.chengong
{
   import flash.display.MovieClip;
   import uiComponent.window.WindowPage;
   
   public class ChenGongMemory extends WindowPage
   {
      
      private var m_mcHas:ChenGongHasSoul;
      
      private var m_mcNot:ChenGongNotSoul;
      
      public function ChenGongMemory(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         m_mcHas = new ChenGongHasSoul(m_content["fla_mcHas"]);
         m_mcNot = new ChenGongNotSoul(m_content["fla_mcNotHas"]);
      }
      
      override public function addInit() : void
      {
         updateData();
      }
      
      override public function removeInit() : void
      {
      }
      
      override public function refresh(param1:int) : void
      {
         if(m_mcNot)
         {
            m_mcNot.updateData();
            updateData();
         }
      }
      
      private function updateData() : void
      {
         if(ChenGongController.instance.isCanOpenTagSec())
         {
            m_mcHas.setVisible(true);
            m_mcNot.setVisible(false);
         }
         else
         {
            m_mcHas.setVisible(false);
            m_mcNot.setVisible(true);
         }
      }
   }
}

