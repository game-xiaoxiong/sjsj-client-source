package control.BiliBili
{
   import cfg.Global;
   import control.data.DataActionControl;
   import data.DataChatMsg;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.filters.DropShadowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import ui.chat.ChatFace;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class BiliItemUI extends Sprite
   {
      
      private static const FACE_NUM:uint = 20;
      
      private var m_text:TextField;
      
      private var m_faceLayer:Sprite;
      
      public var isRenderFace:Boolean;
      
      private var stopRender:Boolean;
      
      private var m_faceList:Array = [];
      
      private var m_chatMsgData:DataChatMsg;
      
      private var m_message:String;
      
      private var m_filter:DropShadowFilter;
      
      private var m_biliItem:BiliItem;
      
      private var m_textformat:TextFormat;
      
      public function BiliItemUI()
      {
         super();
         m_filter = new DropShadowFilter(3,45,0,0.8);
         mouseChildren = false;
         mouseEnabled = false;
         tabEnabled = false;
         this.m_text = new TextField();
         this.m_text.x = 0;
         this.m_text.y = 0;
         m_text.autoSize = "left";
         addChild(this.m_text);
         this.m_faceLayer = new Sprite();
         this.m_faceLayer.x = this.m_text.x;
         this.m_faceLayer.y = this.m_text.y;
         addChild(this.m_faceLayer);
      }
      
      private function clearFace() : void
      {
         var _loc1_:Sprite = null;
         this.isRenderFace = false;
         this.stopRender = true;
         for each(_loc1_ in this.m_faceList)
         {
            this.m_faceLayer.removeChild(_loc1_);
            if(_loc1_ is ChatFace)
            {
               (_loc1_ as ChatFace).destroy();
            }
         }
         this.m_faceList.length = 0;
         this.m_faceList = [];
      }
      
      private function parseInfo() : void
      {
         var _loc2_:String = null;
         var _loc1_:Number = NaN;
         if(m_chatMsgData)
         {
            _loc2_ = this.m_chatMsgData.msgStr;
            _loc1_ = _loc2_.lastIndexOf("|");
            if(_loc1_ != -1)
            {
               _loc2_ = _loc2_.substr(0,_loc1_);
            }
            this.m_message = m_chatMsgData.playerName + ":" + _loc2_;
         }
         else
         {
            this.m_message = m_biliItem.text;
         }
      }
      
      private function formatFaceStr(param1:String) : String
      {
         var _loc2_:String = param1.replace(/#NJK0[1-9]/g," ");
         _loc2_ = _loc2_.replace(/#NJK1[0-9]/g," ");
         return _loc2_.replace(/#NJK2[0-9]/g," ");
      }
      
      private function parseFaceInfo(param1:DataChatMsg, param2:String = "") : void
      {
         var _loc12_:String = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         if(param1.msgStr == null)
         {
            return;
         }
         var _loc10_:TextField = new TextField();
         _loc10_.htmlText = param1.msgStr;
         var _loc13_:String = _loc10_.text;
         var _loc8_:RegExp = /#NJK\d\d/g;
         var _loc9_:Array = _loc13_.match(_loc8_);
         var _loc11_:String = _loc13_;
         var _loc4_:Array = [];
         var _loc3_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < _loc9_.length)
         {
            _loc12_ = _loc9_[_loc6_];
            _loc5_ = _loc11_.indexOf(_loc12_);
            _loc7_ = int(_loc12_.slice(4,6));
            if(_loc7_ == 0 || _loc7_ > 20)
            {
               break;
            }
            _loc11_ = _loc11_.substr(0,_loc5_) + _loc11_.substr(_loc5_ + 5);
            _loc3_.push(_loc7_);
            _loc4_.push(_loc5_);
            _loc6_++;
         }
         param1.faceID = _loc3_;
         param1.faceIndex = _loc4_;
      }
      
      private function preParseFace(param1:String) : String
      {
         param1 = StringUtil.replace(param1,"酷","#NJK17");
         param1 = StringUtil.replace(param1,"狂","#NJK18");
         param1 = StringUtil.replace(param1,"炫","#NJK19");
         return StringUtil.replace(param1,"拽","#NJK20");
      }
      
      public function updateMsgItem(param1:BiliItem) : void
      {
         this.clearFace();
         this.m_biliItem = param1;
         this.m_chatMsgData = param1.chatMsg;
         if(m_chatMsgData)
         {
            m_chatMsgData.msgStr = preParseFace(m_chatMsgData.msgStr);
            parseFaceInfo(this.m_chatMsgData," ");
         }
         this.parseInfo();
         m_textformat = new TextFormat();
         m_textformat.color = param1.color;
         m_textformat.size = param1.size;
         m_textformat.bold = true;
         m_text.filters = [m_filter];
         this.m_text.text = formatFaceStr(this.m_message);
         m_text.setTextFormat(m_textformat);
         if(this.m_chatMsgData && this.m_chatMsgData.faceID.length > 0)
         {
            this.stopRender = false;
            this.isRenderFace = true;
            this.parseFace();
            this.parseQuickFace();
         }
      }
      
      private function parseQuickFace() : void
      {
      }
      
      private function getSpaceNum(param1:int, param2:int, param3:String = " ") : String
      {
         var _loc8_:int = 0;
         var _loc11_:String = param3;
         var _loc10_:TextField = new TextField();
         _loc10_.text = _loc11_;
         var _loc6_:TextFormat = new TextFormat();
         _loc6_.size = param2;
         _loc6_.letterSpacing = null;
         _loc10_.setTextFormat(_loc6_);
         var _loc4_:Rectangle = _loc10_.getCharBoundaries(0);
         var _loc5_:int = _loc4_.width;
         var _loc9_:int = Math.ceil(param1 / _loc5_);
         var _loc7_:String = "";
         _loc8_ = 0;
         while(_loc8_ < _loc9_)
         {
            _loc7_ += _loc11_;
            _loc8_++;
         }
         return _loc7_;
      }
      
      private function parseFace() : void
      {
         var _loc4_:Sprite = null;
         var _loc1_:Rectangle = null;
         var _loc2_:int = 0;
         var _loc8_:BitmapData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:String = null;
         var _loc10_:String = null;
         var _loc7_:TextFormat = null;
         var _loc11_:Array = [];
         while(_loc2_ < this.m_chatMsgData.faceID.length)
         {
            if(m_chatMsgData.faceID[_loc2_] <= 16)
            {
               _loc4_ = new ChatFace(Global.g_ResourcesManager,DataActionControl.getInstance(),this.m_chatMsgData.faceID[_loc2_]);
            }
            else
            {
               _loc4_ = new Sprite();
               _loc8_ = Global.g_ResourcesManager.getResForBitmap("InstanceView_Quick" + m_chatMsgData.faceID[_loc2_]);
               _loc4_.graphics.beginBitmapFill(_loc8_,null,false,true);
               _loc4_.graphics.drawRect(0,0,_loc8_.width,_loc8_.height);
               _loc4_.graphics.endFill();
            }
            if(_loc2_ > 0)
            {
               _loc5_ = int(this.m_chatMsgData.faceIndex[_loc2_]) + _loc11_[_loc2_ - 1] - 1 * _loc2_;
            }
            else
            {
               _loc5_ = int(this.m_chatMsgData.faceIndex[_loc2_]);
            }
            _loc6_ = m_chatMsgData.playerName.length + 1;
            _loc9_ = _loc5_ + _loc6_;
            _loc3_ = getSpaceNum(_loc4_.width,_loc4_.height);
            if(_loc11_.length > 0)
            {
               _loc11_.push(_loc3_.length + _loc11_[_loc11_.length - 1]);
            }
            else
            {
               _loc11_.push(_loc3_.length);
            }
            _loc10_ = m_text.text;
            _loc10_ = _loc10_.substr(0,_loc9_) + _loc3_ + _loc10_.substr(_loc9_ + 1);
            m_text.text = _loc10_;
            m_text.setTextFormat(m_textformat);
            _loc7_ = new TextFormat();
            _loc7_.size = _loc4_.height;
            _loc7_.letterSpacing = null;
            m_text.setTextFormat(_loc7_,_loc9_,_loc9_ + _loc3_.length);
            _loc1_ = this.m_text.getCharBoundaries(_loc9_);
            if(_loc1_)
            {
               PromptControl.getInstance().debugText(StringUtil.format("x:{0},y:{1},w:{2},h:{3}",_loc1_.x,_loc1_.y,_loc1_.width,_loc1_.height));
               if(m_chatMsgData.faceID[_loc2_] <= 16)
               {
                  _loc4_.x = _loc1_.x + 13;
                  _loc4_.y = _loc1_.y + 27;
               }
               else
               {
                  _loc4_.x = _loc1_.x;
                  _loc4_.y = _loc1_.y;
               }
            }
            else
            {
               _loc1_ = this.m_text.getCharBoundaries(m_text.length - 1);
               _loc4_.x = _loc1_.x;
               _loc4_.y = m_text.y - _loc4_.height + m_text.height;
            }
            this.m_faceLayer.addChild(_loc4_);
            this.m_faceList.push(_loc4_);
            _loc2_++;
         }
      }
   }
}

