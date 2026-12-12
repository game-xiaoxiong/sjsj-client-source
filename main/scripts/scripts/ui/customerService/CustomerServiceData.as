package ui.customerService
{
   import common.php_interface.PayJs;
   import control.data.DataSoulPalace;
   import control.gp.GPControl;
   import control.room.RoomControl;
   import data.DataChatMsg;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.prompt.PromptControl;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class CustomerServiceData extends ItemRenderer implements ISelectable
   {
      
      private var m_data:DataChatMsg;
      
      private var m_contentTxt:TextField;
      
      private var m_selected:Boolean;
      
      private var m_txtWidth:int;
      
      private var m_format:TextFormat;
      
      public function CustomerServiceData()
      {
         super();
         buttonMode = true;
         mouseChildren = true;
      }
      
      override public function newInstance() : *
      {
         return new CustomerServiceData();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_contentTxt = new TextField();
         m_format = new TextFormat();
         m_format.leading = 4;
         m_format.font = "宋体";
         m_contentTxt.width = 360;
         m_contentTxt.height = 180;
         m_contentTxt.wordWrap = true;
         m_contentTxt.selectable = false;
         m_contentTxt.defaultTextFormat = m_format;
         addElement(m_contentTxt);
      }
      
      override public function set data(param1:Object) : void
      {
         m_data = param1 as DataChatMsg;
         if(!m_data)
         {
            return;
         }
         m_contentTxt.htmlText = "  " + m_data.playerName + "\n<font size=\'13px\'>" + m_data.msgStr + "</font>";
         m_contentTxt.addEventListener("link",onTextEvent);
         this.measuredHeight = this.m_contentTxt.textHeight + 10;
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredWidth = 360;
         measuredHeight = this.m_contentTxt.height;
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      private function onTextEvent(param1:TextEvent) : void
      {
         PromptControl.getInstance().debugText(param1.text);
         switch(param1.text)
         {
            case "myEvent1":
               PayJs.ShowPayView();
               break;
            case "myEvent2":
               DataSoulPalace.getInstance().openSkill();
               ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
               break;
            case "myEvent3":
               if(RoomControl.getInstance().isInRoom)
               {
                  PromptControl.getInstance().autoDestroyText("房间内无法打开升级页面");
               }
               else
               {
                  DataSoulPalace.getInstance().openLevelUp();
                  ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
               }
               break;
            case "myEvent4":
               GPControl.getInstance().openPanel();
               break;
            case "myEvent5":
               if(ModuleManager.getInstance().isOpen(StaticModule.name_SoulPalace))
               {
                  return;
               }
               ModuleManager.getInstance().openOrClosePanel(StaticModule.name_SoulPalace);
         }
      }
   }
}

