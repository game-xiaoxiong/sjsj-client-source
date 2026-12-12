package ui.shortcut
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class AudienceCommentUI extends CommonSubUI
   {
      
      private static const BTN_NUM:int = 4;
      
      private static const CONTENT_ARR:Array = [""];
      
      private var m_btnVec:Vector.<SimpleButton> = new Vector.<SimpleButton>();
      
      public function AudienceCommentUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_btnVec.push(m_content["fla_btn" + _loc1_]);
            m_btnVec[_loc1_ - 1].addEventListener("click",onMouseClick);
            _loc1_++;
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(SimpleButton(param1.currentTarget));
         ShortcutControl.getInstance().quickSend(_loc2_,m_uiIndex);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
   }
}

