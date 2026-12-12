package ui.login
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.base.LimitCharsInput;
   import ui.base.UIFactory;
   import ui.base.XyTextButton;
   import ui.prompt.PromptControl;
   import wx.component.Label;
   
   public final class WindowDeleteRole extends Sprite
   {
      
      private var m_input:LimitCharsInput;
      
      private var m_okButton:XyTextButton;
      
      private var m_cancelButton:XyTextButton;
      
      public function WindowDeleteRole()
      {
         super();
         this.init();
         mouseEnabled = false;
         tabEnabled = false;
         tabChildren = false;
      }
      
      private function init() : void
      {
         var _loc2_:Bitmap = UIFactory.getVbg("login_2_01_1","lo2","login_2_01_3",120);
         addChild(_loc2_);
         var _loc1_:Label = new Label();
         _loc1_.autoSize = false;
         _loc1_.textAlign = "center";
         _loc1_.text = "请输入您要删除的角色名称";
         _loc1_.fontColor = 16777215;
         _loc1_.setActualSize(250,20);
         _loc1_.move((width - _loc1_.width) / 2,18);
         addChild(_loc1_);
         this.m_input = new LimitCharsInput();
         this.m_input.autoSize = false;
         this.m_input.textAlign = "center";
         this.m_input.fontColor = 16777215;
         this.m_input.limitChars = 12;
         this.m_input.setActualSize(100,23);
         this.m_input.move((width - this.m_input.width) / 2,_loc1_.y + _loc1_.height + 10);
         addChild(this.m_input);
         this.m_okButton = this.getOneButton("确 定",width / 2 - 35 - 15,this.m_input.y + this.m_input.height + 15);
         this.m_cancelButton = this.getOneButton("取 消",width / 2 + 15,this.m_okButton.y);
      }
      
      private function getOneButton(param1:String, param2:int, param3:int) : XyTextButton
      {
         var _loc4_:XyTextButton = new XyTextButton();
         _loc4_.labelText = param1;
         _loc4_.move(param2,param3);
         _loc4_.addEventListener("click",this.onButtonClickHandler);
         addChild(_loc4_);
         return _loc4_;
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         switch(param1.currentTarget)
         {
            case this.m_okButton:
               if(this.m_input.validateEmpty() || this.m_input.validateWhiteSpace())
               {
                  PromptControl.getInstance().autoDestroyText("输入不合法");
               }
               else
               {
                  dispatchEvent(new Event("complete"));
               }
               break;
            case this.m_cancelButton:
               dispatchEvent(new Event("cancel"));
         }
      }
      
      public function resetInput() : void
      {
         this.m_input.text = "";
         if(stage)
         {
            stage.focus = this.m_input.textField;
            this.m_input.setSelection(0,0);
         }
      }
      
      public function getDelName() : String
      {
         return this.m_input.text;
      }
      
      public function destroy() : void
      {
         this.m_okButton.removeEventListener("click",this.onButtonClickHandler);
         this.m_cancelButton.removeEventListener("click",this.onButtonClickHandler);
         this.m_okButton = null;
         this.m_cancelButton = null;
         this.m_input = null;
      }
   }
}

