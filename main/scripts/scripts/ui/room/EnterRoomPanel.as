package ui.room
{
   import cfg.Global;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.window.F_window;
   
   public class EnterRoomPanel extends F_window
   {
      
      private var m_roomId:int;
      
      private var m_txtPassWord:TextField;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_siteType:int = 0;
      
      public function EnterRoomPanel(param1:MovieClip)
      {
         super(param1);
         this.hasMask = true;
         this.m_txtPassWord = this.m_mainView.fla_txtPassword as TextField;
         this.m_btnConfirm = this.m_mainView.fla_btnConfirm as SimpleButton;
         this.m_txtPassWord.maxChars = 6;
         this.m_txtPassWord.restrict = "A-Za-z0-9";
         this.m_btnConfirm.addEventListener("click",onConfirm);
         this.addEventListener("keyDown",stopKeyDown);
      }
      
      public function set siteType(param1:int) : void
      {
         m_siteType = param1;
      }
      
      public function set roomId(param1:int) : void
      {
         this.m_roomId = param1;
      }
      
      public function reset() : void
      {
         this.m_txtPassWord.text = "";
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         this.windowClose();
         RoomControl.getInstance().requestEnterRoom(this.m_roomId,this.m_txtPassWord.text,m_siteType);
      }
      
      private function stopKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      override public function show() : void
      {
         super.show();
         Global.g_Stage.focus = m_txtPassWord;
      }
   }
}

