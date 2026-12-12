package debuge.GMCommand.ui
{
   import debuge.GMCommand.Control.CommandModule;
   import debuge.GMCommand.data.CommandConfigData;
   import debuge.GMCommand.data.CommandConfigDataItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonMcButton;
   
   public class TypeItemUI
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcButton:CommonMcButton;
      
      private var m_type:String;
      
      private var m_curDataItemVec:Vector.<CommandConfigDataItem>;
      
      public function TypeItemUI(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_mcButton = new CommonMcButton(m_content);
         m_mcButton.addEventListener("click",onMouseClick);
      }
      
      public function set type(param1:String) : void
      {
         m_type = param1;
         m_curDataItemVec = CommandConfigData.getInstance().getTypeItem(m_type);
         if(m_curDataItemVec == null)
         {
            m_content.visible = false;
         }
         else
         {
            m_content.visible = true;
         }
         m_mcButton.label = m_type;
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         CommandModule.getInstance().updateCommandItems(m_curDataItemVec);
         CommandModule.getInstance().setTypeText(m_type);
      }
   }
}

