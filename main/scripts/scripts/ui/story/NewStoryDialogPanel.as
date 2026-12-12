package ui.story
{
   import cfg.Global;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitNewGuideAll;
   import control.map.MapTransportControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import ui.map.BossPointArrow;
   import ui.prompt.PromptControl;
   import wx.core.UIComponent;
   
   public class NewStoryDialogPanel extends UIComponent
   {
      
      public static const LEFT:int = 0;
      
      public static const RIGHT:int = 1;
      
      private var m_leftDialog:TalkingDialog;
      
      private var m_rightDialog:TalkingDialog;
      
      private var m_currentDialog:TalkingDialog;
      
      private var m_data:NewStoryDialogData;
      
      private var m_backGround:Sprite;
      
      private var m_limitBuff:BuffLimitNewGuideAll;
      
      public function NewStoryDialogPanel()
      {
         super();
         this.layer = 9;
         m_backGround = new Sprite();
         m_backGround.graphics.beginFill(0,0);
         m_backGround.graphics.drawRect(0,0,1000,560);
         m_backGround.graphics.endFill();
         this.addChild(this.m_backGround);
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("Fla_GuideTalkingDialog") as MovieClip;
         m_leftDialog = new TalkingDialog(_loc1_);
         this.addChild(_loc1_);
         this.pushMovingObject(_loc1_);
         _loc1_ = Global.g_ResourcesManager.getResForDisObj("Fla_GuideTalkingDialog_Right") as MovieClip;
         m_rightDialog = new TalkingDialog(_loc1_);
         this.addChild(_loc1_);
         this.pushMovingObject(_loc1_);
         this.side = 0;
         this.closeByEsc = false;
      }
      
      private function set side(param1:int) : void
      {
         if(param1 == 1)
         {
            this.m_currentDialog = this.m_rightDialog;
            this.m_rightDialog.visible = true;
            this.m_leftDialog.visible = false;
         }
         else
         {
            this.m_currentDialog = this.m_leftDialog;
            this.m_rightDialog.visible = false;
            this.m_leftDialog.visible = true;
         }
      }
      
      public function set dialogData(param1:NewStoryDialogData) : void
      {
         this.m_data = param1;
         if(param1.headDir == 1)
         {
            this.side = 0;
         }
         else
         {
            this.side = 1;
         }
         this.m_currentDialog.initVisible(param1.showTop,true,false,false,false,false,true);
         this.m_currentDialog.initStoryInfo(param1.storyId,param1.stepId);
         this.m_currentDialog.firstSectionName = param1.sectionFirstName;
         this.m_currentDialog.secondSectionName = param1.sectionSecondName;
         if(param1.showType == 1)
         {
            this.m_currentDialog.showJump = true;
            if(param1.jumpStep == 0)
            {
               PromptControl.getInstance().debugText("这一步有跳过但是没有填跳到哪一步！");
            }
         }
         else
         {
            this.m_currentDialog.showJump = false;
         }
         this.m_currentDialog.setHeadPic(param1.headPic,param1.headX,param1.headY,param1.picDir);
         this.m_currentDialog.setShowOutSoulMark(param1.soulId);
         this.m_currentDialog.hintText = this.m_data.hint;
         this.m_currentDialog.speakerName = this.m_data.speakerName;
         if(this.isPopUp)
         {
            this.m_currentDialog.startDialog(param1.text);
         }
      }
      
      override public function show() : void
      {
         super.show();
         MapTransportControl.getInstance().storyShowSwitch = false;
         BossPointArrow.getBossPointArrow().storyShowArrow = false;
         if(this.m_data)
         {
            this.m_currentDialog.startDialog(this.m_data.text);
         }
         this.addEventListener("click",onClick);
         Global.g_Stage.addEventListener("keyDown",onKeyDown);
         Global.g_LocalEvents.addEventListener("JUMP_OVER",onJumpOver);
         m_limitBuff = new BuffLimitNewGuideAll(GameData.me);
         BuffControl.getInstance().addClientBuff(m_limitBuff,GameData.g_id);
      }
      
      override public function hide() : void
      {
         super.hide();
         MapTransportControl.getInstance().storyShowSwitch = true;
         BossPointArrow.getBossPointArrow().storyShowArrow = true;
         this.removeEventListener("click",onClick);
         Global.g_LocalEvents.removeEventListener("JUMP_OVER",onJumpOver);
         if(m_limitBuff)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,this.m_limitBuff.id);
            m_limitBuff = null;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(this.m_currentDialog.isTextOver)
         {
            this.dispatchEvent(new Event("complete"));
         }
         else
         {
            this.m_currentDialog.textSpeedUp();
         }
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 32)
         {
            this.onClick(null);
         }
      }
      
      private function onJumpOver(param1:NewStoryEvent) : void
      {
      }
   }
}

