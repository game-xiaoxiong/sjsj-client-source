package debuge.GMCommand.ui
{
   import debuge.GMCommand.Control.CommandModule;
   import debuge.GMCommand.data.CommandConfigData;
   import debuge.GMCommand.data.CommandConfigDataItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonMcButton;
   
   public class CommandItemUI
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcButton:CommonMcButton;
      
      private var m_configDataItem:CommandConfigDataItem;
      
      private var m_configId:int;
      
      public function CommandItemUI(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_mcButton = new CommonMcButton(m_content);
         m_mcButton.addEventListener("click",onMouseClick);
      }
      
      public function set configId(param1:int) : void
      {
         m_configId = param1;
         m_configDataItem = CommandConfigData.getInstance().getCommandItem(m_configId);
         if(m_configDataItem != null)
         {
            m_content.visible = true;
            m_mcButton.label = m_configDataItem.title;
         }
         else
         {
            m_content.visible = false;
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         if(m_configDataItem != null)
         {
            CommandModule.getInstance().setInputText(m_configDataItem.command);
            CommandModule.getInstance().setOutputText(m_configDataItem.disc);
         }
      }
   }
}

