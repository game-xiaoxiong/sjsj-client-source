package ui.room
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mission.DataMissionControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class CreatRoomPanel extends F_window
   {
      
      private var m_mcRoomCode:MovieClip;
      
      private var m_btnSetCode:F_button;
      
      private var m_btnClear:F_button;
      
      private var m_txtPassWord:TextField;
      
      private var m_txtRoomName:TextField;
      
      private var m_roomType:int;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_resetRoomName:String;
      
      public function CreatRoomPanel(param1:MovieClip)
      {
         super(param1);
         this.hasMask = true;
         this.m_txtRoomName = this.m_mainView["fla_txtRoomName"] as TextField;
         this.m_btnConfirm = this.m_mainView["fla_btnConfirm"] as SimpleButton;
         m_mcRoomCode = this.m_mainView["fla_mcRoomCode"];
         m_btnClear = new F_button(this.m_mcRoomCode["fla_btnClear"] as SimpleButton);
         m_btnSetCode = new F_button(this.m_mainView["fla_btnSetCode"] as SimpleButton);
         this.m_txtPassWord = this.m_mcRoomCode["fla_txtPassword"] as TextField;
         this.m_txtPassWord.maxChars = 6;
         this.m_txtPassWord.restrict = "A-Za-z0-9";
         this.m_txtRoomName.maxChars = 6;
         this.m_btnConfirm.addEventListener("click",onConfirm);
         this.m_btnSetCode.addEventListener("click",onSetCode);
         this.m_btnClear.addEventListener("click",onClearPassWord);
         this.addEventListener("keyDown",stopKeyDown);
      }
      
      private function onSetCode(param1:MouseEvent) : void
      {
         this.m_btnSetCode.visible = false;
         this.m_mcRoomCode.visible = true;
         Global.g_Stage.focus = this.m_txtPassWord;
      }
      
      private function onClearPassWord(param1:MouseEvent) : void
      {
         this.m_btnSetCode.visible = true;
         this.m_mcRoomCode.visible = false;
         this.m_txtPassWord.text = "";
      }
      
      public function reset(param1:int) : void
      {
         var _loc2_:String = null;
         if(RoomControl.getInstance().checkRoomType(param1) == 2)
         {
            if(GameData.me.name.length > 3)
            {
               _loc2_ = GameData.me.name;
            }
            else
            {
               _loc2_ = GameData.me.name + "的队伍";
            }
            this.m_txtRoomName.text = _loc2_;
         }
         else if(RoomControl.getInstance().checkRoomType(param1) == 1)
         {
            this.m_txtRoomName.text = GameData.me.name + "的队伍";
         }
         else if(RoomControl.getInstance().checkRoomType(param1) == 10)
         {
            this.m_txtRoomName.text = GameData.me.name + "在此";
         }
         else
         {
            this.m_txtRoomName.text = GameData.me.name + "的队伍";
         }
         this.m_mcRoomCode.visible = false;
         this.m_btnSetCode.visible = true;
         this.m_txtPassWord.text = "";
         this.m_roomType = param1;
         m_resetRoomName = this.m_txtRoomName.text;
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = this.m_txtRoomName.text != m_resetRoomName;
         if(this.m_txtRoomName.text == "")
         {
            PromptControl.getInstance().autoDestroyText("房间名字不能为空");
            return;
         }
         if(DataMissionControl.getInstance().getTaskLineIsComp(9) || !_loc2_)
         {
            RoomControl.getInstance().requestCreatRoom(m_roomType,this.m_txtRoomName.text,this.m_txtPassWord.text,_loc2_);
            this.windowClose();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("完成任务《讨伐！南华仙教！》后才可修改房间名字");
         }
      }
      
      private function stopKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      override public function show() : void
      {
         super.show();
         Global.g_Stage.focus = this;
      }
   }
}

