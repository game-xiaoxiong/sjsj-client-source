package ui.messageWindow.icon
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.ui.ChatMessageControl;
   import data.friendData.ReceiveChatMsgData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import func.orbmentGuide.OrbmentGuideControl;
   import uiComponent.text.F_label;
   import utils.HashMap;
   
   public final class MessageWindowMessageIcon extends Sprite implements ITween
   {
      
      private var m_data:HashMap;
      
      private var m_box:Sprite;
      
      private var m_opened:Boolean = false;
      
      private var t_back:Bitmap;
      
      private var m_tempMsgArr:Array = [];
      
      private var m_timeNum:int = 0;
      
      private var m_timer:int = 0;
      
      private var m_noticeTip:MovieClip;
      
      private var m_num:F_label;
      
      private var m_btnChat:SimpleButton;
      
      private var m_icon:MovieClip;
      
      private var m_hasContent:Boolean;
      
      public function MessageWindowMessageIcon()
      {
         super();
         this.init();
      }
      
      public function get hasContent() : Boolean
      {
         return m_hasContent;
      }
      
      private function init() : void
      {
         var _loc1_:TextFormat = new TextFormat(null,12,16776960,false);
         m_icon = Global.g_ResourcesManager.getResForDisObj("SJ_privateChatIcon") as MovieClip;
         if(!m_icon)
         {
            m_hasContent = false;
            return;
         }
         m_hasContent = true;
         m_num = new F_label(m_icon["fla_textNum"]);
         m_num.text = "0";
         m_icon.buttonMode = true;
         this.addChild(m_icon);
         (m_icon["fla_mcHeadGirl"] as MovieClip).visible = true;
         (m_icon["fla_mcHeadBoy"] as MovieClip).visible = false;
         m_btnChat = m_icon["fla_btnChat"] as SimpleButton;
         m_btnChat.addEventListener("click",this.toggle_list2);
      }
      
      private function loseFocus(param1:FocusEvent) : void
      {
         if(this.m_box && this.m_box.parent)
         {
            this.m_opened = false;
            Global.g_SceneManager.removeChildFromScene(this.m_box,8);
         }
      }
      
      public function updateData(param1:HashMap) : void
      {
         this.m_data = param1;
         if(!m_num)
         {
            return;
         }
         if(!m_icon)
         {
            m_icon = Global.g_ResourcesManager.getResForDisObj("SJ_privateChatIcon") as MovieClip;
            if(m_icon)
            {
               m_icon.buttonMode = true;
               m_icon.addEventListener("click",toggle_list2);
               addChild(m_icon);
            }
         }
         this.update();
      }
      
      private function update() : void
      {
         var _loc2_:ReceiveChatMsgData = null;
         var _loc1_:int = 0;
         m_num.text = m_data.size().toString();
         if(this.m_data.values()[0] && this.m_data.values()[0][2] && this.m_data.values()[0][2] is ReceiveChatMsgData)
         {
            _loc2_ = this.m_data.values()[0][2] as ReceiveChatMsgData;
            _loc1_ = int(_loc2_.roleSex);
            if(!m_icon)
            {
               return;
            }
            switch(_loc1_)
            {
               case 0:
                  (m_icon["fla_mcHeadGirl"] as MovieClip).visible = true;
                  (m_icon["fla_mcHeadBoy"] as MovieClip).visible = false;
                  break;
               case 1:
                  (m_icon["fla_mcHeadGirl"] as MovieClip).visible = false;
                  (m_icon["fla_mcHeadBoy"] as MovieClip).visible = true;
            }
         }
      }
      
      private function toggle_list(param1:MouseEvent) : void
      {
         if(this.m_data && this.m_data.keys().length == 1 && this.m_opened == false)
         {
            this.openChatOrSysMsgPanel();
         }
         else
         {
            this.m_opened = !this.m_opened;
            if(this.m_opened)
            {
               this.createList();
            }
            else if(this.m_box && this.m_box.parent)
            {
               Global.g_SceneManager.removeChildFromScene(this.m_box,8);
            }
         }
      }
      
      private function toggle_list2(param1:MouseEvent) : void
      {
         if(OrbmentGuideControl.isInGuide)
         {
            return;
         }
         this.openChatOrSysMsgPanel();
         this.update();
      }
      
      private function createList() : void
      {
         var _loc5_:Array = null;
         var _loc6_:ReceiveChatMsgData = null;
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(this.m_data == null)
         {
            return;
         }
         if(this.m_box && this.m_box.parent)
         {
            this.m_box.parent.removeChild(this.m_box);
         }
         this.m_tempMsgArr = [];
         this.m_box = new Sprite();
         var _loc1_:Array = this.m_data.values();
         while(_loc2_ < _loc1_.length)
         {
            if(_loc3_ >= 10)
            {
               break;
            }
            _loc5_ = _loc1_[_loc2_] as Array;
            if(_loc5_ && _loc5_.length >= 2)
            {
               _loc6_ = ReceiveChatMsgData(_loc5_[2]);
               if(_loc6_ != null)
               {
                  _loc4_ = {
                     "t_sortTime":_loc6_.m_sortTime,
                     "data":_loc6_
                  };
                  this.m_tempMsgArr.push(_loc4_);
                  _loc3_++;
               }
            }
            _loc2_++;
         }
         this.sortIcon();
         if(this.m_opened)
         {
            this.m_box.x = x - int((this.m_box.width - width) / 2);
            this.m_box.y = int(y - this.m_box.height);
            Global.g_SceneManager.addChildToScene(this.m_box,8);
         }
      }
      
      private function sortIcon() : void
      {
         var _loc3_:ItemMessage = null;
         var _loc1_:ReceiveChatMsgData = null;
         var _loc2_:int = 0;
         this.m_tempMsgArr.sortOn("t_sortTime",2 | 0x10);
         while(_loc2_ < this.m_tempMsgArr.length)
         {
            _loc1_ = this.m_tempMsgArr[_loc2_].data;
            _loc3_ = new ItemMessage(_loc1_.roleName);
            _loc3_.y = _loc2_ * _loc3_.height;
            this.m_box.addChild(_loc3_);
            _loc2_++;
         }
      }
      
      private function openChatOrSysMsgPanel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:String = this.m_data.values()[0][1];
         if(this.m_data.values()[0][2] is ReceiveChatMsgData)
         {
            _loc1_ = int((this.m_data.values()[0][2] as ReceiveChatMsgData).roleID);
         }
         ChatMessageControl.getInstance().openWindow(_loc2_,_loc1_);
      }
      
      public function refresh(param1:int) : void
      {
         this.m_timeNum += param1;
         if(this.m_timeNum > 100)
         {
            this.next_alpha();
            this.m_timeNum = 0;
            this.m_timer++;
         }
         if(this.m_timer >= 15)
         {
            this.destroy();
         }
      }
      
      public function destroy() : void
      {
         alpha = 1;
         TweenControl.getInstance().removeTween(this);
         this.m_timeNum = 0;
         this.m_timer = 0;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function next_alpha() : void
      {
         alpha = [0.7,1][this.m_timer % 2];
      }
      
      private function finish_anim() : void
      {
         alpha = 1;
      }
      
      public function play() : void
      {
         if(m_icon)
         {
            m_icon.play();
         }
      }
      
      public function stop() : void
      {
         if(m_icon)
         {
            m_icon.stop();
         }
      }
   }
}

