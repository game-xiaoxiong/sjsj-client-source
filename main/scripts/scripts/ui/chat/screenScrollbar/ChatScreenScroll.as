package ui.chat.screenScrollbar
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.DataChatMsg;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import ui.chat.ChatCfg;
   import utils.ColorTool;
   
   public final class ChatScreenScroll extends Sprite implements ITween
   {
      
      private const TXT_WIDTH:Number = 385;
      
      private const BG_WIDTH:Number = 385;
      
      private const TXT_HEIGHT:Number = 25;
      
      private const SCROLL_TIMES:uint = 3;
      
      private const TIME_SIGLE:uint = 10000;
      
      private var m_scrollTime:uint = 0;
      
      private var m_speed:Number = 0;
      
      private var m_bg:DisplayObject;
      
      private var m_mask:DisplayObject;
      
      private var m_sprite:Sprite;
      
      private var m_text:TextField;
      
      private var m_msgList:Array;
      
      private var m_isRunFalg:Boolean;
      
      private var m_data:DataChatMsg;
      
      public function ChatScreenScroll()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         tabChildren = false;
         tabEnabled = false;
         mouseChildren = false;
         mouseEnabled = false;
         m_speed = (385 + 385) / 10000;
         m_msgList = [];
         var _loc1_:TextFormat = new TextFormat("宋体");
         _loc1_.color = 16763955;
         _loc1_.size = 15;
         m_text = new TextField();
         m_text.height = 25;
         m_text.defaultTextFormat = _loc1_;
         m_text.selectable = false;
         m_text.mouseEnabled = false;
         m_text.filters = ColorTool.BLACK_BORDER;
         m_mask = creatMask();
         addChild(m_mask);
         m_sprite = new Sprite();
         m_sprite.addChild(m_text);
         m_sprite.mask = m_mask;
         m_sprite.x = 385 + 100;
         m_sprite.y = 17;
         addChild(m_sprite);
         m_sprite.addEventListener("click",onTextClick);
      }
      
      public function addScrollMsg(param1:DataChatMsg) : void
      {
         this.m_msgList.push(param1);
         if(!m_isRunFalg)
         {
            reinit();
         }
         initBackGround();
         TweenControl.getInstance().addTween(this);
      }
      
      private function initBackGround() : void
      {
         if(!m_bg)
         {
            m_bg = Global.g_ResourcesManager.getResForDisObj("SJ_Prompt_AutoDestroyText_Frame");
            m_bg.x = 30;
            m_bg.width = 550;
            m_bg.y = 10;
            (m_bg as Sprite).mouseChildren = false;
            (m_bg as Sprite).mouseEnabled = false;
            addChildAt(m_bg,0);
         }
      }
      
      private function reinit() : void
      {
         var _loc1_:DataChatMsg = m_msgList.shift();
         if(_loc1_)
         {
            m_data = _loc1_;
            m_isRunFalg = true;
            m_text.htmlText = onChannelNameHand(_loc1_) + _loc1_.msgStr;
            m_text.width = m_text.textWidth + 100;
            m_sprite.x = 385 + 100;
            Global.g_SceneManager.addChildToScene(this,8);
         }
         else
         {
            m_data = null;
            destroy();
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_sprite.x -= int(param1 * m_speed);
         if(0 - m_sprite.x >= m_sprite.width)
         {
            m_scrollTime = m_scrollTime + 1;
            m_sprite.x = 385 + 100;
         }
         if(m_scrollTime >= 3)
         {
            reinit();
            m_scrollTime = 0;
         }
      }
      
      public function get complete() : Boolean
      {
         return true;
      }
      
      public function destroy() : void
      {
         m_isRunFalg = false;
         TweenControl.getInstance().removeTween(this);
         if(parent)
         {
            DisplayObjectContainer(parent).removeChild(this);
         }
      }
      
      private function creatMask() : Shape
      {
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(16773120);
         _loc1_.graphics.drawRect(0,0,385 - 20,25);
         _loc1_.graphics.endFill();
         _loc1_.x = 120;
         _loc1_.y = 10;
         return _loc1_;
      }
      
      private function onTextClick(param1:MouseEvent) : void
      {
         if(m_data && m_data.url && m_data.url != "")
         {
            navigateToURL(new URLRequest(m_data.url),"_blank");
         }
      }
      
      private function onChannelNameHand(param1:DataChatMsg) : String
      {
         var _loc4_:String = "<font color=\'" + ChatCfg.HCOLOR_SCROLL + "\'>";
         var _loc2_:String = "<font color=\'" + ChatCfg.HCOLOR_PLAYER_SCROLL + "\'>";
         var _loc3_:String = "</font>";
         return _loc2_ + "[" + param1.playerName + "]" + _loc3_ + " " + _loc4_ + ":";
      }
   }
}

