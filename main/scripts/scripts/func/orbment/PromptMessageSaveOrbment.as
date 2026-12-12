package func.orbment
{
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptMessageSaveOrbment extends AbsPromptMessage
   {
      
      private var m_callBackType:int;
      
      private var m_param:Array;
      
      public function PromptMessageSaveOrbment(param1:int, param2:Array = null)
      {
         super();
         m_type = 2;
         m_msg = "星盘尚未保存，是否先保存星盘";
         m_title = "神将星盘";
         m_yesLabel = "保存";
         m_noLabel = "不保存";
         m_callBackType = param1;
         this.m_param = param2;
      }
      
      override public function onYes(param1:Object = null) : void
      {
         OrbmentModule.getInstance().requestSave();
      }
      
      override public function onNo() : void
      {
         OrbmentModule.getInstance().clearBackUp();
         switch(m_callBackType - 1)
         {
            case 0:
               OrbmentModule.getInstance().showSkillPanel();
               break;
            case 1:
               OrbmentModule.getInstance().setCurrentPanel(m_param[0]);
               break;
            case 2:
               OrbmentModule.getInstance().closeOrbmentPanel();
               break;
            case 3:
               OrbmentModule.getInstance().changeSlot(m_param[0]);
               break;
            case 4:
               OrbmentModule.getInstance().changeToHoleView();
         }
      }
   }
}

