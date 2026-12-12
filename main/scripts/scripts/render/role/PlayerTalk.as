package render.role
{
   import cfg.Global;
   import cfg.GlobalResource;
   import control.ObjectManager;
   import control.data.DataActionControl;
   import data.DataChatMsg;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import render.IRenderItem;
   import ui.base.UIFactory;
   import ui.chat.ChatFace;
   import ui.chat.ChatUtils;
   
   public class PlayerTalk extends Sprite implements IRenderItem
   {
      
      public static const LEFT:int = -1;
      
      public static const RIGHT:int = 1;
      
      public var isRenderFace:Boolean;
      
      public var m_text:TextField;
      
      private var m_textWidth:int;
      
      private var m_faceLayer:Sprite;
      
      private var m_chatMsgData:DataChatMsg;
      
      private var m_bubbleBg:DisplayObject;
      
      private var m_weiBa:Bitmap;
      
      private var m_message:String;
      
      private var m_faceList:Array = [];
      
      private var stopRender:Boolean;
      
      private var m_pause:int;
      
      public function PlayerTalk()
      {
         super();
         this.init();
         this.parseBackGround();
         mouseChildren = false;
         mouseEnabled = false;
         tabEnabled = false;
      }
      
      private function init() : void
      {
         this.m_weiBa = UIFactory.getBitmap("SJ_Player_Talk_wb");
         this.m_weiBa.y = -5;
         this.m_weiBa.x = -this.m_weiBa.width / 2;
         this.addChild(this.m_weiBa);
         this.m_text = new TextField();
         this.m_text.x = 0;
         this.m_text.y = 0;
         this.m_text.width = 170;
         this.m_text.wordWrap = true;
         this.m_text.multiline = true;
         this.m_text.mouseEnabled = false;
         this.m_text.textColor = 16777215;
         this.m_text.autoSize = "left";
         addChild(this.m_text);
         this.m_faceLayer = new Sprite();
         this.m_faceLayer.x = this.m_text.x;
         this.m_faceLayer.y = this.m_text.y;
         addChild(this.m_faceLayer);
      }
      
      public function updataMsgItem(param1:DataChatMsg) : void
      {
         this.clearFace();
         this.m_pause = 10000;
         this.m_chatMsgData = param1;
         ChatUtils.parseFaceInfo(this.m_chatMsgData);
         this.parseInfo();
         switch(int(this.m_chatMsgData.shareId))
         {
            case 0:
               this.m_text.textColor = 16776960;
               break;
            case 1:
               this.m_text.textColor = 16777215;
               break;
            case 3:
               this.m_text.textColor = 11206400;
               break;
            case 13:
               this.m_text.textColor = 11206400;
               break;
            default:
               this.m_text.textColor = 16777215;
         }
         this.m_text.htmlText = ChatUtils.analysisMsg(this.m_message);
         this.m_textWidth = this.m_text.textWidth;
         this.m_text.height = this.m_text.textHeight + 10;
         if(this.m_chatMsgData.faceID.length > 0)
         {
            this.stopRender = false;
            this.isRenderFace = true;
            this.parseFace();
         }
         this.parseBackGround();
      }
      
      private function parseInfo() : void
      {
         var _loc2_:String = this.m_chatMsgData.msgStr;
         var _loc1_:Number = _loc2_.lastIndexOf("|");
         if(_loc1_ != -1)
         {
            _loc2_ = _loc2_.substr(0,_loc1_);
         }
         this.m_message = _loc2_;
      }
      
      private function parseBackGround() : void
      {
         if(!this.m_bubbleBg)
         {
            this.m_bubbleBg = GlobalResource.getDisplayObject(GlobalResource.PLAYER_TALKFRAME);
         }
         addChildAt(this.m_bubbleBg,0);
         this.m_bubbleBg.width = this.m_textWidth + 16;
         this.m_bubbleBg.height = this.m_text.textHeight + 16;
         if(this.m_bubbleBg.height < 30)
         {
            this.m_bubbleBg.height = 30;
         }
         if(this.m_bubbleBg.width < 30)
         {
            this.m_bubbleBg.width = 30;
         }
         this.m_text.x = 6 - this.m_bubbleBg.width * 0.5;
         this.m_text.y = 8 - this.m_bubbleBg.height;
         this.m_faceLayer.x = this.m_text.x;
         this.m_faceLayer.y = this.m_text.y;
      }
      
      private function parseFace() : void
      {
         var _loc3_:ChatFace = null;
         var _loc1_:Rectangle = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_chatMsgData.faceID.length)
         {
            _loc3_ = new ChatFace(Global.g_ResourcesManager,DataActionControl.getInstance(),this.m_chatMsgData.faceID[_loc2_]);
            _loc1_ = this.m_text.getCharBoundaries(int(this.m_chatMsgData.faceIndex[_loc2_]));
            if(_loc1_)
            {
               _loc3_.x = _loc1_.x + 13;
               _loc3_.y = _loc1_.y + 27;
            }
            this.m_faceLayer.addChild(_loc3_);
            this.m_faceList.push(_loc3_);
            _loc2_++;
         }
      }
      
      private function clearFace() : void
      {
         var _loc1_:ChatFace = null;
         this.isRenderFace = false;
         this.stopRender = true;
         for each(_loc1_ in this.m_faceList)
         {
            this.m_faceLayer.removeChild(_loc1_);
            _loc1_.destroy();
         }
         this.m_faceList.length = 0;
         this.m_faceList = [];
         if(this.m_bubbleBg)
         {
            if(this.m_bubbleBg.parent)
            {
               removeChild(this.m_bubbleBg);
            }
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:ChatFace = null;
         this.m_pause -= param1;
         if(!this.isRenderFace)
         {
            return;
         }
         for each(_loc2_ in this.m_faceList)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function isCompleted() : Boolean
      {
         if(this.m_pause <= 0)
         {
            return true;
         }
         return false;
      }
      
      public function destroy() : void
      {
         this.clearFace();
         ObjectManager.getInstance().recycleTalkFrame(this);
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function get self() : DisplayObjectContainer
      {
         return null;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

