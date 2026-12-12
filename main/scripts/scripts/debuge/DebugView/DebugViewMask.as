package debuge.DebugView
{
   import cfg.Global;
   import control.data.DataSoulAvatarControl;
   import data.GameData;
   import data.SoulAvatarData;
   import event.LocalEvent;
   import flash.events.MouseEvent;
   import ui.base.XyTextArea;
   import ui.base.XyTextButton;
   import wx.component.Label;
   import wx.component.Panel;
   
   public class DebugViewMask extends Panel
   {
      
      private static var s_inputHistoryPos:int = 0;
      
      private static var s_inputHistory:Array = [];
      
      private const MAX_HISTORY_INPUT:int = 200;
      
      private var m_textAreaIdle:XyTextArea;
      
      private var m_textAreaWalk:XyTextArea;
      
      private var m_textAreaJump:XyTextArea;
      
      private var m_btnIdleOK:XyTextButton;
      
      private var m_btnIdleClear:XyTextButton;
      
      private var m_btnWalkOK:XyTextButton;
      
      private var m_btnWalkClear:XyTextButton;
      
      private var m_btnJumpOK:XyTextButton;
      
      private var m_btnJumpClear:XyTextButton;
      
      private var _soulAvatar:SoulAvatarData;
      
      public function DebugViewMask()
      {
         super();
         m_textAreaIdle = new XyTextArea();
         m_textAreaIdle.fontColor = 0;
         m_textAreaIdle.editable = true;
         m_textAreaIdle.selectable = true;
         m_textAreaIdle.y = 20;
         m_textAreaIdle.setActualSize(70,40);
         addChild(m_textAreaIdle);
         m_textAreaWalk = new XyTextArea();
         m_textAreaWalk.fontColor = 0;
         m_textAreaWalk.editable = true;
         m_textAreaWalk.y = 80;
         m_textAreaWalk.setActualSize(70,40);
         addChild(m_textAreaWalk);
         m_textAreaJump = new XyTextArea();
         m_textAreaJump.fontColor = 0;
         m_textAreaJump.editable = true;
         m_textAreaJump.y = 140;
         m_textAreaJump.setActualSize(70,40);
         addChild(m_textAreaJump);
         var _loc2_:Label = new Label();
         _loc2_.fontColor = 0;
         _loc2_.text = "站立:";
         _loc2_.x = 0;
         _loc2_.y = 0;
         addChild(_loc2_);
         var _loc3_:Label = new Label();
         _loc3_.fontColor = 0;
         _loc3_.text = "移动:";
         _loc3_.x = 0;
         _loc3_.y = 60;
         addChild(_loc3_);
         var _loc1_:Label = new Label();
         _loc1_.fontColor = 0;
         _loc1_.text = "跳跃:";
         _loc1_.x = 0;
         _loc1_.y = 120;
         addChild(_loc1_);
         m_btnIdleOK = new XyTextButton();
         m_btnIdleOK.labelText = "保存";
         m_btnIdleOK.x = 75;
         m_btnIdleOK.y = 25;
         m_btnIdleOK.addEventListener("click",onIdleBtnOKClick);
         addChild(m_btnIdleOK);
         m_btnWalkOK = new XyTextButton();
         m_btnWalkOK.labelText = "保存";
         m_btnWalkOK.x = 75;
         m_btnWalkOK.y = 85;
         m_btnWalkOK.addEventListener("click",onWalkBtnOKClick);
         addChild(m_btnWalkOK);
         m_btnJumpOK = new XyTextButton();
         m_btnJumpOK.labelText = "保存";
         m_btnJumpOK.x = 75;
         m_btnJumpOK.y = 145;
         m_btnJumpOK.addEventListener("click",onJumpBtnOKClick);
         addChild(m_btnJumpOK);
         Global.g_LocalEvents.addEventListener("SOUL_CHANGE",onSoulChange);
      }
      
      private function onSoulChange(param1:LocalEvent) : void
      {
         this.update();
      }
      
      private function onIdleBtnOKClick(param1:MouseEvent) : void
      {
         trace(m_textAreaIdle.text);
         this._soulAvatar.maskIdlePos = m_textAreaIdle.text.split(",");
      }
      
      private function onIdleBtnClear(param1:MouseEvent) : void
      {
      }
      
      private function onWalkBtnOKClick(param1:MouseEvent) : void
      {
         trace(m_textAreaWalk.text);
         this._soulAvatar.maskWalkPos = m_textAreaWalk.text.split(",");
      }
      
      private function onWalkBtnClear(param1:MouseEvent) : void
      {
      }
      
      private function onJumpBtnOKClick(param1:MouseEvent) : void
      {
         trace(m_textAreaJump.text);
         this._soulAvatar.maskJumpPos = m_textAreaJump.text.split(",");
      }
      
      private function onJumpBtnClear(param1:MouseEvent) : void
      {
      }
      
      public function update() : void
      {
         _soulAvatar = DataSoulAvatarControl.getInstance().getSoulAvata(GameData.me.soulID);
         if(_soulAvatar)
         {
            m_textAreaIdle.text = _soulAvatar.maskIdlePos[0] + "," + _soulAvatar.maskIdlePos[1];
            m_textAreaWalk.text = _soulAvatar.maskWalkPos[0] + "," + _soulAvatar.maskWalkPos[1];
            m_textAreaJump.text = _soulAvatar.maskJumpPos[0] + "," + _soulAvatar.maskJumpPos[1];
         }
         else
         {
            m_textAreaIdle.text = "无武魂配置";
            m_textAreaIdle.text = "无武魂配置";
            m_textAreaIdle.text = "无武魂配置";
         }
      }
   }
}

