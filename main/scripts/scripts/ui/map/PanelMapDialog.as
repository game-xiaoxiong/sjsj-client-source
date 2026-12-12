package ui.map
{
   import cfg.*;
   import control.*;
   import control.map.*;
   import event.*;
   import flash.display.*;
   import flash.events.*;
   import flash.filters.*;
   import flash.text.*;
   import flash.utils.*;
   import ui.base.*;
   import wx.component.*;
   
   public class PanelMapDialog extends XyTitlePanel
   {
      
      public static const SPACE_L:Number = 10;
      
      public static const SPACE_U:Number = 25;
      
      public static const SPACE_HEIGHT:Number = 30;
      
      public static const HEIGHT_MAX:Number = 200;
      
      public static const HEIGHT_MIN:Number = 136;
      
      private var m_width:Number = 488;
      
      private var m_height:Number = 200;
      
      private var m_cacelBtn:XyTextButton;
      
      private var m_goonBtn:XyTextButton;
      
      private var m_textField:Text;
      
      private var m_riaTxtCon:Sprite;
      
      private var m_npcHead:DisplayObject;
      
      private var m_curPage:uint;
      
      private var m_curTaskID:uint;
      
      private var m_curState:uint;
      
      private var m_sendTime:Timer;
      
      public var m_learnConfirm:Sprite;
      
      private var m_divideImg:DisplayObject;
      
      private var m_background:DisplayObject;
      
      private var m_title:Label;
      
      private var m_xml:XML;
      
      public function PanelMapDialog()
      {
         super();
         this.setBackGround();
         this.init();
      }
      
      public static function getShowType(param1:uint, param2:uint) : int
      {
         var _loc5_:* = null;
         var _loc3_:uint = param1;
         var _loc6_:uint = param2;
         if(_loc6_ == 1)
         {
            return 1;
         }
         var _loc4_:* = Global.g_ResourcesManager.getResXML("dialog_box");
         if(_loc4_ != null)
         {
            _loc5_ = _loc4_.item.(@id == _loc3_).state.(@st == _loc6_);
            return _loc5_.@showType;
         }
         return 0;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredWidth = 475;
         measuredHeight = 143;
      }
      
      private function setBackGround() : void
      {
         this.m_background = this.getBmpBg(143);
         addChild(this.m_background);
      }
      
      private function init() : void
      {
         this.m_cacelBtn = this.createBtn("  完 成  ");
         this.m_goonBtn = this.createBtn("  继 续  ");
         this.m_cacelBtn.addEventListener("click",this.onOverTaskHand);
         this.m_goonBtn.addEventListener("click",this.onNextHand);
         this.x = 1000 / 2 - width / 2;
         this.y = 560 / 2 - this.m_height / 2 + 130;
         this.m_sendTime = new Timer(1000,10);
         this.m_sendTime.addEventListener("timerComplete",this.sendClose);
         this.initPan();
      }
      
      private function initPan() : void
      {
         this.m_textField = new Text();
         this.m_textField.setActualSize(440,this.m_textField.textHeight + 10);
         this.m_textField.selectable = false;
         this.m_textField.x = 10;
         this.m_textField.y = 25 + 7;
         this.m_textField.filters = UIFactory.getBlackGlowFilter();
         this.addChild(this.m_textField);
         this.m_divideImg = GlobalResource.getDisplayObject(GlobalResource.Split_Line);
         this.m_divideImg.width = 438;
         this.m_divideImg.x = this.m_textField.x;
         this.m_divideImg.y = this.m_textField.y + this.m_textField.height;
         addChild(this.m_divideImg);
         var _loc1_:Number = this.m_textField.y + this.m_textField.height + 30;
         this.updataBackgroundH(_loc1_);
         super.setActualSize(this.m_background.width,this.m_background.height);
         setChildIndex(super.closeBtn,this.numChildren - 1);
         this.createNameText();
      }
      
      private function createNameText() : void
      {
         var _loc1_:GlowFilter = new GlowFilter();
         _loc1_.color = 0;
         _loc1_.alpha = 1;
         _loc1_.blurX = 2;
         _loc1_.blurY = 2;
         _loc1_.strength = 2;
         _loc1_.quality = 2;
         this.m_title = new Label();
         this.m_title.bold = true;
         this.m_title.fontSize = 15;
         this.m_title.filters = [_loc1_];
         addChildAt(this.m_title,this.numChildren - 1);
         this.m_title.x = 10;
         this.m_title.y = 10;
      }
      
      private function getBmpBg(param1:Number) : DisplayObject
      {
         var _loc2_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.NPC_BG);
         _loc2_.height = param1;
         _loc2_.width = 483;
         return _loc2_;
      }
      
      private function updataBackgroundH(param1:int) : void
      {
         this.m_background = this.getBmpBg(param1);
      }
      
      private function createBtn(param1:String) : XyTextButton
      {
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = param1;
         return _loc2_;
      }
      
      public function onSpaceNextHand() : void
      {
         if(this.m_cacelBtn.parent && this.m_goonBtn.parent == null)
         {
            this.onOverTaskHand(new MouseEvent(""));
            return;
         }
         this.onNextHand(new MouseEvent(""));
      }
      
      private function onNextHand(param1:MouseEvent) : void
      {
         this.m_sendTime.reset();
         this.updatePage(this.m_curPage + 1,this.m_curTaskID,this.m_curState);
      }
      
      private function onOverTaskHand(param1:MouseEvent) : void
      {
         this.close();
      }
      
      public function updatePage(param1:uint, param2:uint, param3:uint) : void
      {
         this.m_sendTime.start();
         this.updataNpcHead(param1,param2,param3);
         this.updataNpcSpeak(param1,param2,param3);
         this.updataNpcBtn(param1,param2,param3);
         this.updataTaskInfo(param1,param2,param3);
      }
      
      public function updataTaskInfo(param1:uint, param2:uint, param3:uint) : void
      {
         this.m_curPage = param1;
         this.m_curTaskID = param2;
         this.m_curState = param3;
      }
      
      private function updataNpcBtn(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc7_:XML = null;
         var _loc8_:* = null;
         var _loc4_:* = 0;
         var _loc10_:* = null;
         var _loc5_:uint = param1;
         var _loc6_:uint = param2;
         var _loc9_:uint = param3;
         _loc7_ = this.putDialogXML();
         if(_loc7_ == null)
         {
            return;
         }
         _loc8_ = _loc7_.item.(@id == _loc6_).state.(@st == _loc9_);
         if(_loc8_ == null)
         {
            return;
         }
         _loc4_ = _loc8_.@end;
         if(_loc4_)
         {
            this.removeChild(this.m_goonBtn);
         }
         else
         {
            this.m_goonBtn.x = 415;
            this.m_goonBtn.y = 116;
            this.addChild(this.m_goonBtn);
         }
         _loc10_ = _loc8_.page.(@id == _loc5_).attribute("end");
         if((int(_loc10_)) == 1)
         {
            this.removeChild(this.m_goonBtn);
            this.addChild(this.m_cacelBtn);
            this.m_cacelBtn.x = 415;
            this.m_cacelBtn.y = 116;
         }
         setChildIndex(super.closeBtn,this.numChildren - 1);
         closeBtn.x = 455;
         closeBtn.y = 4;
      }
      
      private function updataNpcHead(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc7_:XML = null;
         var _loc8_:* = null;
         var _loc4_:* = 0;
         var _loc10_:* = null;
         var _loc5_:uint = param1;
         var _loc6_:uint = param2;
         var _loc9_:uint = param3;
         _loc7_ = this.putDialogXML();
         if(_loc7_ == null)
         {
            return;
         }
         _loc8_ = _loc7_.item.(@id == _loc6_).state.(@st == _loc9_);
         if(_loc8_ == null)
         {
            return;
         }
         _loc4_ = _loc8_.@end;
         if(this.m_npcHead != null)
         {
            this.removeChild(this.m_npcHead);
         }
         _loc10_ = Global.g_ResourcesManager.getResForBitmap(_loc8_.page.(@id == _loc5_).attribute("face"));
         this.m_npcHead = new Bitmap(_loc10_);
         switch(String(_loc8_.page.(@id == _loc5_).attribute("layout")))
         {
            case "left":
               this.m_npcHead.x = 0;
               this.m_npcHead.y = 0 - this.m_npcHead.height;
               break;
            case "center":
               this.m_npcHead.x = this.m_width / 2 - this.m_npcHead.width / 2;
               this.m_npcHead.y = 0 - this.m_npcHead.height;
               break;
            case "right":
               this.m_npcHead.x = this.m_width - this.m_npcHead.width;
               this.m_npcHead.y = 0 - this.m_npcHead.height;
         }
         this.addChild(this.m_npcHead);
      }
      
      private function updataNpcSpeak(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc6_:XML = null;
         var _loc7_:* = null;
         var _loc15_:* = 0;
         var _loc9_:* = 0;
         var _loc12_:* = 0;
         var _loc8_:String = null;
         var _loc19_:String = null;
         var _loc4_:* = null;
         var _loc21_:* = null;
         var _loc11_:* = null;
         var _loc20_:* = null;
         var _loc14_:* = null;
         var _loc13_:* = 0;
         var _loc16_:* = null;
         var _loc10_:RegExp = null;
         var _loc5_:uint = param1;
         var _loc17_:uint = param2;
         var _loc18_:uint = param3;
         _loc6_ = this.putDialogXML();
         if(_loc6_ == null)
         {
            return;
         }
         _loc7_ = _loc6_.item.(@id == _loc17_).state.(@st == _loc18_);
         if(_loc7_ == null)
         {
            return;
         }
         _loc15_ = _loc7_.@end;
         this.m_title.text = _loc7_.page.(@id == _loc5_).attribute("npcName");
         this.m_title.fontColor = uint(_loc7_.page.(@id == _loc5_).attribute("color"));
         _loc9_ = _loc7_.page.(@id == _loc5_).attribute("tallCss");
         _loc12_ = _loc7_.page.(@id == _loc5_).attribute("keyCss");
         _loc8_ = this.getHtml(_loc9_);
         _loc19_ = this.getHtml(_loc12_);
         _loc4_ = _loc7_.page.(@id == _loc5_).attribute("keys");
         _loc21_ = _loc7_.page.(@id == _loc5_).attribute("keyLink");
         _loc11_ = _loc7_.page.(@id == _loc5_).attribute("text");
         _loc20_ = _loc4_.split(/,/);
         _loc14_ = _loc21_.split(/|/);
         _loc13_ = 0;
         while(_loc13_ < _loc20_.length)
         {
            _loc16_ = _loc20_[_loc13_];
            _loc10_ = new RegExp(_loc16_,"g");
            _loc11_ = _loc11_.replace(_loc10_,_loc19_ + _loc16_ + "</font>");
            _loc13_ += 1;
         }
         _loc11_ = _loc8_ + _loc11_ + "</font>";
         this.m_textField.htmlText = _loc11_;
         this.m_textField.setActualSize(440,this.m_textField.height);
         this.m_textField.filters = UIFactory.getBlackGlowFilter();
         this.m_divideImg.y = this.m_textField.height + this.m_textField.y + 5;
      }
      
      private function putDialogXML() : XML
      {
         if(this.m_xml == null)
         {
            this.m_xml = Global.g_ResourcesManager.getResXML("dialog_box");
         }
         return this.m_xml;
      }
      
      private function sendClose(param1:TimerEvent) : void
      {
         this.m_sendTime.stop();
         this.m_sendTime.reset();
         this.close();
      }
      
      private function getTitle(param1:String, param2:uint) : TextField
      {
         var _loc3_:GlowFilter = new GlowFilter();
         _loc3_.color = 0;
         _loc3_.alpha = 1;
         _loc3_.blurX = 2;
         _loc3_.blurY = 2;
         _loc3_.strength = 2;
         _loc3_.quality = 2;
         var _loc4_:TextField = new TextField();
         _loc4_.defaultTextFormat = new TextFormat(null,15,param2,true,false,false,null,null,"center");
         _loc4_.text = param1;
         _loc4_.autoSize = "left";
         _loc4_.filters = [_loc3_];
         _loc4_.selectable = false;
         return _loc4_;
      }
      
      private function getHtml(param1:int) : String
      {
         var _loc3_:* = null;
         var _loc2_:* = null;
         var _loc6_:* = null;
         var _loc7_:* = null;
         var _loc5_:String = null;
         var _loc4_:int = param1;
         _loc3_ = Global.g_ResourcesManager.getResXML("fontSet");
         _loc2_ = _loc3_.item.(@id == _loc4_).@face;
         _loc6_ = _loc3_.item.(@id == _loc4_).@size;
         _loc7_ = _loc3_.item.(@id == _loc4_).@color;
         _loc5_ = "<font";
         if(_loc6_ != "")
         {
            _loc5_ += " size=\'" + _loc6_ + "\'";
         }
         if(_loc2_ != "")
         {
            _loc5_ += " face=\'" + _loc2_ + "\'";
         }
         if(_loc7_ != "")
         {
            _loc5_ += " color=\'" + _loc7_ + "\'";
         }
         return _loc5_ + ">";
      }
      
      public function destroyMapPan() : void
      {
         if(staticCFG.UI_MAPDIALOGPAN_IsOpen == false)
         {
            return;
         }
         staticCFG.UI_MAPDIALOGPAN_IsOpen = false;
         staticCFG.mapdailogStateID = 0;
         staticCFG.mapDailogShowType = 0;
         this.m_sendTime.stop();
         this.m_sendTime.reset();
         var _loc1_:GameEvent = new GameEvent("GAME_CLOSE_MAPDIALOG");
         Global.g_NetEvents.dispatchEvent(_loc1_);
         MapDialogControl.getInstance().closeMapDialogBybtn();
      }
      
      public function close() : void
      {
         this.windowClose(new MouseEvent(""));
      }
      
      override protected function windowClose(param1:MouseEvent) : void
      {
         super.windowClose(param1);
         this.destroyMapPan();
         this.updataTaskInfo(0,0,0);
      }
      
      public function leaveTeamDes() : void
      {
         Global.g_SceneManager.resumeScene();
         this.destroyMapPan();
      }
      
      private function checkWinPan() : void
      {
         var _loc2_:TextField = null;
         var _loc1_:DisplayObject = null;
         if(this.m_learnConfirm == null)
         {
            this.m_learnConfirm = new Sprite();
            _loc2_ = new TextField();
            _loc1_ = GlobalResource.getDisplayObject(GlobalResource.TEXTINPUT);
            _loc1_.width = 80;
            _loc1_.height = 89;
            this.m_learnConfirm.addChild(_loc1_);
            this.m_learnConfirm.addChild(_loc2_);
            _loc1_.width = 230;
            _loc1_.height = 76;
            _loc2_.width = 100;
            _loc2_.height = 15;
            _loc2_.x = _loc1_.width / 2 - _loc2_.width / 2;
            _loc2_.y = _loc1_.height / 2 - _loc2_.height / 2;
            _loc2_.autoSize = "left";
            _loc2_.selectable = false;
            _loc2_.htmlText = "<font color=\"#ffffff\">请等待其他玩家</font>";
            this.m_learnConfirm.x = 400 - this.m_learnConfirm.width / 2;
            this.m_learnConfirm.y = 240 - this.m_learnConfirm.height / 2;
         }
         Global.g_SceneManager.addChildToScene(this.m_learnConfirm,8);
      }
      
      public function destroyWinPan() : void
      {
         if(this.m_learnConfirm != null && this.m_learnConfirm.parent)
         {
            Global.g_SceneManager.removeChildFromScene(this.m_learnConfirm,8);
         }
      }
   }
}

