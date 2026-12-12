package ui.backpack
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   import ui.prompt.PromptControl;
   import wx.component.Label;
   
   public class ViewSecPassDec extends XyTitleWindow
   {
      
      private var m_innerBg:DisplayObject;
      
      private var m_text:TextField;
      
      private var m_textX:int;
      
      private var m_textY:int;
      
      private var m_width:int;
      
      private var m_height:int;
      
      private var m_setPass:XyTextButton;
      
      private var m_unlock:XyTextButton;
      
      private var m_changePass:XyTextButton;
      
      public function ViewSecPassDec()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         title = "二级密码说明";
         mouseEnabled = true;
         mouseChildren = true;
         tabEnabled = false;
         tabChildren = false;
         this.m_textX = 0;
         this.m_textY = 0;
         this.m_width = 320;
         this.m_innerBg = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         this.m_innerBg.width = 300;
         this.m_innerBg.x = 3;
         this.m_innerBg.y = 3;
         (this.m_innerBg as Sprite).mouseEnabled = false;
         (this.m_innerBg as Sprite).mouseChildren = false;
         addElementAt(this.m_innerBg,0);
         var _loc2_:Label = new Label();
         _loc2_.font = "宋体";
         _loc2_.fontSize = 12;
         _loc2_.fontColor = 16777215;
         _loc2_.autoSize = true;
         _loc2_.text = "    开启二级密码保护功能后，该账号下的角色在每次登";
         _loc2_.text += "\n";
         _loc2_.text += "陆游戏时将自动进入锁定状态，该状态下的角色将无法进";
         _loc2_.text += "\n";
         _loc2_.text += "行一下操作：";
         _loc2_.text += "\n";
         _loc2_.text += "1、物品交易";
         _loc2_.text += "\n";
         _loc2_.text += "2、市场交易";
         _loc2_.text += "\n";
         _loc2_.text += "3、元宝消费";
         _loc2_.text += "\n";
         _loc2_.text += "4、帮派捐献";
         _loc2_.text += "\n";
         _loc2_.text += "5、铸造操作";
         _loc2_.text += "\n";
         _loc2_.text += "6、物品丢弃";
         _loc2_.text += "\n";
         _loc2_.text += "    每次登陆后，你必须点击“接触锁定”按钮并正确输";
         _loc2_.text += "\n";
         _loc2_.text += "入二级密码才能使用以上功能。";
         _loc2_.move(3,8);
         addElement(_loc2_);
         this.m_innerBg.height = _loc2_.height + 8;
         var _loc1_:Label = new Label();
         _loc1_.font = "宋体";
         _loc1_.fontSize = 12;
         _loc1_.fontColor = 52685;
         _loc1_.autoSize = true;
         _loc1_.text = "注：为了你的账号安全，建议您立即点击“设置密码”";
         _loc1_.text += "\n";
         _loc1_.text += "按钮进行二级密码设置。";
         _loc1_.text += "\n";
         _loc1_.text += "*建议二级密码设置不要与游戏登陆密码相同";
         _loc1_.text += "\n";
         _loc1_.text += "*密码保护信息中的密码保护问题与答案一经填写，将不";
         _loc1_.text += "\n";
         _loc1_.text += "可更改、删除。";
         _loc1_.move(3,_loc2_.y + _loc2_.height + 3);
         addElement(_loc1_);
         this.m_innerBg.height = this.m_innerBg.height + _loc1_.height + 8;
         this.m_setPass = this.getOneButton("设置密码",45,22,33,_loc1_.height + _loc1_.y + 10);
         this.m_unlock = this.getOneButton("解除锁定",45,22,111,this.m_setPass.y);
         this.m_changePass = this.getOneButton("修改密码",45,22,189,this.m_setPass.y);
         this.m_unlock.enabled = false;
         this.m_changePass.enabled = false;
         this.m_height = this.m_innerBg.height + 60;
      }
      
      override protected function measure() : void
      {
         measuredWidth = this.m_width;
         measuredHeight = this.m_height;
      }
      
      public function popInit() : void
      {
         this.setFocus(true);
         this.m_setPass.addEventListener("click",this.onButtonClickHandler);
         this.m_unlock.addEventListener("click",this.onButtonClickHandler);
         this.m_changePass.addEventListener("click",this.onButtonClickHandler);
      }
      
      public function removeInit() : void
      {
         this.setFocus(false);
         this.m_setPass.removeEventListener("click",this.onButtonClickHandler);
         this.m_unlock.removeEventListener("click",this.onButtonClickHandler);
         this.m_changePass.removeEventListener("click",this.onButtonClickHandler);
      }
      
      private function getOneButton(param1:String, param2:Number, param3:Number, param4:Number, param5:Number) : XyTextButton
      {
         var _loc6_:XyTextButton = new XyTextButton();
         _loc6_.labelText = param1;
         _loc6_.fontSize = 12;
         _loc6_.setActualSize(param2,param3);
         _loc6_.move(param4,param5);
         addElement(_loc6_);
         return _loc6_;
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         if(param1.target == this.m_setPass)
         {
            PromptControl.getInstance().autoDestroyText("设置密码");
         }
         if(param1.target == this.m_unlock)
         {
            PromptControl.getInstance().autoDestroyText("解除锁定");
         }
         if(param1.target == this.m_changePass)
         {
            PromptControl.getInstance().autoDestroyText("修改密码");
         }
         BackpackControl.getInstance().closeSecPass();
      }
      
      override public function windowClose() : void
      {
         BackpackControl.getInstance().closeSecPass();
      }
   }
}

