package ui.masterApprentice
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
   
   public class EditRecalationPanel extends CommonWindow
   {
      
      private var m_btnCancel:SimpleButton;
      
      private var m_btnSave:SimpleButton;
      
      private var m_txtInputName:CommonInputText;
      
      public function EditRecalationPanel()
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
         m_txtInputName.maxChar = 25;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         resourceName = "MasterApprentice_Res";
         mainViewClass = "SJ_EditRecalation_Mc";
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
         var rename:Function;
         var failCallback:Function;
         var ev:MouseEvent = param1;
         if(m_txtInputName.getContentStr() == "")
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("修改的宣言不能为空");
            return;
         }
         rename = function():void
         {
            if(m_txtInputName.getContentStr().length > 25)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("长度不能超过25个字符");
               return;
            }
            doEdit();
         };
         failCallback = function():void
         {
         };
         RickSociatyNameRequest.checkName(m_txtInputName.getContentStr(),rename,failCallback,true,true);
      }
      
      private function doEdit() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9088);
         _loc1_.writeUTF(m_txtInputName.getContentStr());
         SendData.sendGameData(_loc1_);
      }
      
      private function doRename() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28807);
         _loc1_.writeUTF(m_txtInputName.getContentStr());
         SendData.sendGameData(_loc1_);
      }
   }
}

