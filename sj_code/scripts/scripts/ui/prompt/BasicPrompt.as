package ui.prompt
{
   import cfg.Global;
   import cfg.GlobalResource;
   import cfg.constCFG;
   import control.mouse.grid.AbsGrid;
   import control.prompt.Alert;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import ui.PopUpControl;
   import ui.base.UITools;
   import ui.base.XyCheckBox;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   import uiComponent.grid.F_absGrid;
   import utils.TextFieldUtil;
   import wx.component.Button;
   import wx.events.CloseEvent;
   
   public class BasicPrompt extends XyTitleWindow
   {
      
      private var m_content:String;
      
      private var textField:TextField;
      
      private var m_tipText:TextField;
      
      private var m_frame:DisplayObject;
      
      private var buttons:Array = [];
      
      public var buttonFlags:uint = 4;
      
      private var _promptMessage:IPromptMessage;
      
      private var textWidth:int;
      
      private var textHeight:int;
      
      private var m_minHeight:int = 210;
      
      private var m_gridlist:Vector.<AbsGrid>;
      
      private var m_goodsBar:Sprite;
      
      private var m_checkBox:XyCheckBox;
      
      private var m_checkBoxLabel:String;
      
      private var m_autoClose:Boolean;
      
      private var m_propList:Array;
      
      public function BasicPrompt(param1:uint, param2:IPromptMessage)
      {
         paddingLeft = 4;
         paddingTop = 4;
         paddingRight = 4;
         paddingBottom = 4;
         this.buttonFlags = param1;
         this._promptMessage = param2;
         super();
         if(param2.isSwitchClose() == true)
         {
            Global.g_NetEvents.addEventListener(GameEvent.GAME_SCENETYPE_SUCCESS_CHANGE,this.onSwitchMap);
         }
         x = param2.x;
         y = param2.y;
      }
      
      public function get content() : String
      {
         return this.m_content;
      }
      
      public function set content(param1:String) : void
      {
         this.m_content = param1;
         this.textField.htmlText = param1;
      }
      
      public function get promptMessage() : IPromptMessage
      {
         return this._promptMessage;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:String = null;
         var _loc2_:Button = null;
         super.createChildren();
         this.m_frame = UITools.getDisplayObjectBg(GlobalResource.TEXTAREA,245,100,10,16);
         addElement(this.m_frame);
         this.m_checkBox = new XyCheckBox();
         this.m_checkBox.visible = false;
         this.m_checkBox.addEventListener(MouseEvent.CLICK,this.clickCheckBox);
         addElement(this.m_checkBox);
         var _loc3_:TextFormat = new TextFormat();
         _loc3_.size = 16;
         _loc3_.font = "Arial";
         _loc3_.bold = true;
         this.textField = new TextField();
         this.textField.selectable = false;
         this.textField.autoSize = TextFieldAutoSize.LEFT;
         this.textField.defaultTextFormat = _loc3_;
         this.textField.textColor = 6684672;
         this.textField.addEventListener(TextEvent.LINK,this.textLinkHandler);
         this.textField.width = 220;
         this.textField.multiline = true;
         this.textField.wordWrap = true;
         this.textField.htmlText = this.promptMessage.content;
         addElement(this.textField);
         this.m_tipText = TextFieldUtil.getCommonTextField(255);
         this.m_tipText.filters = null;
         _loc3_ = this.m_tipText.defaultTextFormat;
         _loc3_.size = 12;
         this.m_tipText.defaultTextFormat = _loc3_;
         this.m_tipText.text = this.promptMessage.tipContent;
         this.m_tipText.width = 220;
         this.m_tipText.multiline = true;
         this.m_tipText.wordWrap = true;
         addElement(this.m_tipText);
         if(Boolean(this.buttonFlags & Alert.OK))
         {
            if(this.promptMessage.okLabel == "")
            {
               _loc1_ = String("确定");
            }
            else
            {
               _loc1_ = this.promptMessage.okLabel;
            }
            _loc2_ = this.createButton(_loc1_,"OK");
         }
         if(Boolean(this.buttonFlags & Alert.YES))
         {
            if(this.promptMessage.yesLabel == "")
            {
               _loc1_ = String("是");
            }
            else
            {
               _loc1_ = this.promptMessage.yesLabel;
            }
            _loc2_ = this.createButton(_loc1_,"YES");
         }
         if(Boolean(this.buttonFlags & Alert.NO))
         {
            if(this.promptMessage.noLabel == "")
            {
               _loc1_ = String("否");
            }
            else
            {
               _loc1_ = this.promptMessage.noLabel;
            }
            _loc2_ = this.createButton(_loc1_,"NO");
         }
         if(Boolean(this.buttonFlags & Alert.CANCEL))
         {
            if(this.promptMessage.cancelLabel == "")
            {
               _loc1_ = String("取消");
            }
            else
            {
               _loc1_ = this.promptMessage.cancelLabel;
            }
            _loc2_ = this.createButton(_loc1_,"CANCEL");
         }
         titleLb.fontColor = 16777215;
         titleLb.fontSize = 16;
         this.initGrid();
      }
      
      private function initGrid() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         var _loc4_:MovieClip = null;
         var _loc6_:int = 0;
         this.m_propList = this._promptMessage.propList;
         if(!this.m_propList || this.m_propList.length == 0)
         {
            return;
         }
         this.m_goodsBar = new Sprite();
         addElement(this.m_goodsBar);
         var _loc5_:int = int(this.m_propList.length);
         _loc1_ = 0;
         while(_loc1_ < _loc5_)
         {
            _loc4_ = Global.g_ResourcesManager.namespace1::getResForDisObj("SJ_Prop_Holder") as MovieClip;
            _loc2_ = new F_absGrid(0,_loc4_);
            _loc3_ = this.m_propList[_loc1_];
            _loc2_.enabled = _loc3_.enabled;
            _loc2_.addOrUpdateIcon(_loc3_);
            this.m_goodsBar.addChild(_loc4_);
            if(_loc1_ > 4)
            {
               _loc6_ = _loc5_ - 3;
               _loc2_.x = ((_loc1_ - 4) * 2 - _loc6_) * 21 + 114;
               _loc2_.y = 42;
            }
            else
            {
               if(_loc5_ > 5)
               {
                  _loc6_ = 5;
               }
               else
               {
                  _loc6_ = _loc5_;
               }
               _loc2_.x = (_loc1_ * 2 - _loc6_) * 21 + 114;
               _loc2_.y = 0;
            }
            _loc1_++;
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         this.textHeight = this.textField.height;
         this.textHeight = this.m_tipText.height + 10 + this.textHeight;
         measuredHeight = 50 + 15;
         measuredHeight += this.textHeight + 40 + 35;
         measuredWidth = this._promptMessage.width;
         this.m_checkBoxLabel = this._promptMessage.checkLabel;
         if(this.m_checkBoxLabel != "")
         {
            measuredHeight += 30;
            this.m_checkBox.label = this.m_checkBoxLabel;
            this.m_checkBox.visible = true;
         }
         if(Boolean(this.m_goodsBar))
         {
            measuredHeight += 50;
         }
         if(measuredHeight < this.m_minHeight)
         {
            measuredHeight = this.m_minHeight;
         }
         if(measuredHeight > constCFG.VIEW_HEIGHT)
         {
            measuredHeight = constCFG.VIEW_HEIGHT;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         super.updateDisplayList(param1,param2);
         titleLb.move(0,12);
         closeBtn.move(measuredWidth - 58,2);
         if(Boolean(m_skinInstance))
         {
            _loc4_ = param2 - Button(this.buttons[0]).height - m_skinInstance.edgeMetrics.bottom - 10;
            _loc5_ = this.buttons.length * (this.buttons[0].width + 32) - 32;
            _loc3_ = Math.round((param1 - _loc5_) / 2);
            _loc6_ = 0;
            while(_loc6_ < this.buttons.length)
            {
               this.buttons[_loc6_].move(_loc3_,_loc4_ - 3);
               this.buttons[_loc6_].tabIndex = _loc6_ + 1;
               _loc3_ += this.buttons[_loc6_].width + 32;
               _loc6_++;
            }
            if(this.m_checkBox.visible)
            {
               this.m_checkBox.move((param1 - this.m_checkBox.width) / 2,_loc4_ - 58 - 30);
            }
         }
         this.m_frame.height = param2 - 110;
         this.m_frame.width = measuredWidth - 65;
         this.textField.x = 20;
         if(Boolean(this.m_propList) && this.m_propList.length > 5)
         {
            this.textField.y = 20;
         }
         else
         {
            this.textField.y = 40;
         }
         this.textField.width = measuredWidth - 90;
         if(Boolean(this.m_goodsBar))
         {
            if(Boolean(this.m_propList) && this.m_propList.length > 5)
            {
               this.m_goodsBar.y = this.textField.y + this.textField.height;
            }
            else
            {
               this.m_goodsBar.y = this.textField.y + this.textField.height + 6;
            }
            this.m_goodsBar.x = this.textField.x;
            this.m_tipText.x = this.textField.x;
            this.m_tipText.y = this.m_goodsBar.y + this.m_goodsBar.height + 6;
         }
         else
         {
            this.m_tipText.x = this.textField.x;
            this.m_tipText.y = this.textField.y + this.textField.height + 6;
         }
      }
      
      private function createButton(param1:String, param2:String) : XyTextButton
      {
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.name = param2;
         _loc3_.buttonMode = true;
         _loc3_.labelText = param1;
         _loc3_.addEventListener(MouseEvent.CLICK,this.clickHandler);
         _loc3_.owner = parent;
         addChild(_loc3_);
         this.buttons.push(_loc3_);
         return _loc3_;
      }
      
      protected function keyDownHandler(param1:KeyboardEvent) : void
      {
      }
      
      private function textLinkHandler(param1:TextEvent) : void
      {
         this.promptMessage.linkHandler(param1);
      }
      
      private function clickCheckBox(param1:MouseEvent) : void
      {
         this.promptMessage.onCheckBox(this.m_checkBox.selected);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = Button(param1.currentTarget).name;
         var _loc3_:BasicPrompt = BasicPrompt(param1.currentTarget.parent);
         var _loc4_:CloseEvent = new CloseEvent(CloseEvent.CLOSE);
         _loc3_.visible = false;
         if(_loc2_ == "YES")
         {
            _loc4_.detail = Alert.YES;
         }
         else if(_loc2_ == "NO")
         {
            _loc4_.detail = Alert.NO;
         }
         else if(_loc2_ == "OK")
         {
            _loc4_.detail = Alert.OK;
         }
         else if(_loc2_ == "CANCEL")
         {
            _loc4_.detail = Alert.CANCEL;
         }
         this.autoClose = true;
         _loc3_.dispatchEvent(_loc4_);
         PopUpControl.removePopUp(_loc3_);
      }
      
      public function set autoClose(param1:Boolean) : void
      {
         this.m_autoClose = param1;
      }
      
      public function get autoClose() : Boolean
      {
         return this.m_autoClose;
      }
      
      private function onSwitchMap(param1:Event) : void
      {
         this.windowClose();
      }
      
      override public function windowClose() : void
      {
         this.autoClose = true;
         super.windowClose();
         this.promptMessage.onClose();
         PromptWindowControl.getInstance().removePrompt(this.promptMessage);
         Global.g_NetEvents.removeEventListener(GameEvent.GAME_SCENETYPE_SUCCESS_CHANGE,this.onSwitchMap);
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
