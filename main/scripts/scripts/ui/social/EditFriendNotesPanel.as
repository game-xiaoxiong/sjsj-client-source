package ui.social
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import risk.sociaty.RickSociatyNameRequest;
   import ui.commonComponent.CommonInputText;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   
   public class EditFriendNotesPanel extends CommonWindow
   {
      
      private var m_btnCancel:SimpleButton;
      
      private var m_btnSave:SimpleButton;
      
      private var m_txtInputName:CommonInputText;
      
      public var m_friendId:int;
      
      public function EditFriendNotesPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 450;
         m_mainView.y = 250;
         m_btnSave = m_mainView["fla_btnSave"];
         m_btnCancel = m_mainView["fla_btnCancel"];
         m_btnSave.addEventListener("click",onBtnSaveClicked);
         m_btnCancel.addEventListener("click",onBtnCloseClicked);
         m_txtInputName = new CommonInputText(m_mainView["fla_txtInput"],this,0);
         m_txtInputName.maxChar = 6;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         resourceName = "Friend_Res";
         mainViewClass = "SJ_EditFriendNotes_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         (m_txtInputName as CommonInputText).setText("");
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         (m_txtInputName as CommonInputText).setText("");
         hide();
      }
      
      private function onBtnSaveClicked(param1:MouseEvent) : void
      {
         var ev:MouseEvent = param1;
         var rename:Function = function():void
         {
            if(m_txtInputName.getContentStr().length > 6)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("备注不能超过6个字符");
               return;
            }
            doEdit();
         };
         var failCallback:Function = function():void
         {
         };
         RickSociatyNameRequest.checkName(m_txtInputName.getContentStr(),rename,failCallback,true,true);
      }
      
      private function doEdit() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9164);
         _loc1_.writeInt(m_friendId);
         _loc1_.writeUTF(m_txtInputName.getContentStr());
         SendData.sendGameData(_loc1_);
      }
   }
}

