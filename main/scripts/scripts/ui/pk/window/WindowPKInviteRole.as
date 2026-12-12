package ui.pk.window
{
   import animation.CountDownTween;
   import cfg.GlobalResource;
   import control.TweenControl;
   import data.IroleData;
   import data.soul.SoulModel;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import net.protocol.pk.Send;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   import ui.prompt.PromptControl;
   import utils.TextFieldUtil;
   import wx.component.Label;
   
   public final class WindowPKInviteRole extends XyTitleWindow
   {
      
      private const WIDTH:int = 270;
      
      private const HEIGHT:int = 175;
      
      private var m_text:Label;
      
      private var m_okButton:XyTextButton;
      
      private var m_cancelButton:XyTextButton;
      
      private var m_role:IroleData;
      
      private var m_timeOut:Boolean = false;
      
      private var m_timeNumber:CountDownTween;
      
      public function WindowPKInviteRole()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         title = "切 磋";
         var _loc1_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.TEXTINPUT);
         _loc1_.width = 239;
         _loc1_.height = 90;
         (_loc1_ as Sprite).mouseChildren = false;
         (_loc1_ as Sprite).mouseEnabled = false;
         _loc1_.x = 5;
         _loc1_.y = 5;
         m_text = TextFieldUtil.getOneLabel(250,150,16777215);
         m_text.move(10,10);
         m_text.setWrap();
         addElement(m_text);
         m_timeNumber = new CountDownTween("SJ_Reward_TimeNum",20000,35);
         m_timeNumber.move(150,75);
         addElement(m_timeNumber);
         m_cancelButton = this.getOneButton("拒 绝",210,_loc1_.y + _loc1_.height + 10);
         m_okButton = this.getOneButton("接 受",this.m_cancelButton.x - 40 - 10,this.m_cancelButton.y);
         m_okButton.addEventListener("click",this.onOkClickHandler);
         m_cancelButton.addEventListener("click",this.onCancelClickHandler);
      }
      
      private function getOneButton(param1:String, param2:int, param3:int) : XyTextButton
      {
         var _loc4_:XyTextButton = null;
         _loc4_ = new XyTextButton();
         _loc4_.labelText = param1;
         _loc4_.fontSize = 13;
         _loc4_.setActualSize(45,21);
         _loc4_.move(param2,param3);
         addElement(_loc4_);
         return _loc4_;
      }
      
      override protected function measure() : void
      {
         measuredWidth = 270;
         measuredHeight = 175;
      }
      
      private function onOkClickHandler(param1:MouseEvent) : void
      {
         if(isTimeOut())
         {
            this.m_timeOut = false;
            PromptControl.getInstance().autoDestroyText("<font color=\'#00FF00\'>[" + this.m_role.name + "]</font>对您的切磋邀请已经超时。");
         }
         else
         {
            if(!SoulModel.getInstance().canPK())
            {
               PromptControl.getInstance().autoDestroyText("最少需要3个不同的武魂才能切磋");
               return;
            }
            Send.sendAnswerPK(1);
         }
         this.windowClose();
      }
      
      private function onCancelClickHandler(param1:MouseEvent) : void
      {
         if(this.m_timeOut)
         {
            this.m_timeOut = false;
            PromptControl.getInstance().autoDestroyText("<font color=\'#00FF00\'>[" + this.m_role.name + "]</font>对您的切磋邀请已经超时。");
         }
         else
         {
            Send.sendAnswerPK(0);
            PromptControl.getInstance().autoDestroyText("您拒绝了<font color=\'#00FF00\'>[" + this.m_role.name + "]</font>的切磋邀请。");
         }
         this.windowClose();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         onCancelClickHandler(param1);
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         TweenControl.getInstance().removeTween(m_timeNumber);
      }
      
      public function update(param1:IroleData) : void
      {
         if(this.m_role == param1)
         {
            return;
         }
         this.m_role = param1;
         this.m_timeOut = false;
         var _loc2_:String = "      玩家";
         _loc2_ += TextFieldUtil.getHtmlFont("[" + param1.name + "]","FFFF00",14);
         _loc2_ += "邀请你切磋，是否和他比试一下？\n";
         _loc2_ += TextFieldUtil.getHtmlFont("      " + param1.name + "        等级：" + param1.level,"aaff00",14);
         m_text.fontSize = 14;
         m_text.htmlText = _loc2_;
         m_timeNumber.reset();
         TweenControl.getInstance().addTween(m_timeNumber);
      }
      
      public function setTimeOut() : void
      {
         this.m_timeOut = true;
         onCancelClickHandler(null);
      }
      
      private function isTimeOut() : Boolean
      {
         if(m_timeOut)
         {
            return true;
         }
         return m_timeNumber.complete;
      }
   }
}

