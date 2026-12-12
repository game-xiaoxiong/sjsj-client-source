package newFunc.autumnHarvestFruit
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   
   public class AutumnHarvestFriutItem
   {
      
      private var m_index:int;
      
      protected var m_content:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcChat:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_mcDate:MovieClip;
      
      private var m_mcAction:MovieClip;
      
      public function AutumnHarvestFriutItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_index = param2;
         this.m_content = param1;
         this.initItem();
      }
      
      private function initItem() : void
      {
         m_mcBg = m_content["fla_mcBg"];
         m_mcBg.buttonMode = true;
         m_mcBg.addEventListener("click",onClickTask);
         m_mcChat = m_content["fla_mcChat"];
         m_mcChat.gotoAndStop(m_index);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcDate = m_content["fla_mcDate"];
         m_mcDate.gotoAndStop(m_index);
         m_mcAction = m_content["fla_mcAction"];
         m_mcAction.gotoAndStop(m_index);
         m_mcAction.buttonMode = true;
         m_mcAction.addEventListener("click",onClickTask);
      }
      
      private function onClickTask(param1:MouseEvent) : void
      {
         AutumnHarvestFruitControl.m_type = m_index;
         if(m_index > AutumnHarvestFruitControl.getInstance().m_day)
         {
            PromptControl.getInstance().autoDestroyText("开启时间未到");
         }
         else
         {
            AutumnHarvestFruitControl.getInstance().openItemPanel();
         }
      }
      
      public function update() : void
      {
         if(m_index > AutumnHarvestFruitControl.getInstance().m_day)
         {
            m_mcRedPoint.visible = false;
            m_mcBg.gotoAndStop(1);
            m_mcDate.visible = true;
         }
         else
         {
            m_mcRedPoint.visible = AutumnHarvestFruitControl.getInstance().showRedot(m_index);
            m_mcBg.gotoAndStop(2);
            m_mcDate.visible = false;
         }
      }
   }
}

