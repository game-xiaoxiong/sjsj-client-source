package ui.messageWindow.icon
{
   import animation.*;
   import cfg.*;
   import control.*;
   import control.ui.*;
   import data.*;
   import data.friendData.*;
   import flash.display.*;
   import flash.events.*;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import utils.*;
   import wx.component.*;
   
   public final class AddFriendMessageIcon extends Sprite implements ITween
   {
      
      private var m_noticeTip:MovieClip;
      
      private var m_data:HashMap;
      
      private var m_box:Sprite;
      
      private var m_opened:Boolean = false;
      
      private var t_back:Bitmap;
      
      private var m_tempAddArr:Array = [];
      
      private var m_timeNum:int = 0;
      
      private var m_timer:int = 0;
      
      public function AddFriendMessageIcon()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:TextFormat = new TextFormat(null,12,16776960,false);
         var _loc2_:TextField = new TextField();
         _loc2_.defaultTextFormat = _loc1_;
         _loc2_.x = 6;
         _loc2_.y = 2;
         _loc2_.text = "友";
         _loc2_.mouseEnabled = false;
         _loc2_.width = 27;
         _loc2_.height = 30;
         m_noticeTip = Global.g_ResourcesManager.getResForDisObj("SJ_Notice_Tip") as MovieClip;
         m_noticeTip.addChild(_loc2_);
         this.addChild(m_noticeTip);
         m_noticeTip.buttonMode = true;
         addEventListener("click",this.toggle_list);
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
         this.createList();
      }
      
      private function toggle_list(param1:MouseEvent) : void
      {
         if(this.m_data && this.m_data.keys().length == 1 && this.m_opened == false)
         {
            this.openAddFriendPanel();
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
      
      private function createList() : void
      {
         var _loc5_:Array = null;
         var _loc6_:String = null;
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
         this.m_tempAddArr = [];
         this.m_box = new Sprite();
         var _loc1_:Array = this.m_data.values();
         while(_loc2_ < _loc1_.length)
         {
            if(_loc3_ >= 5)
            {
               break;
            }
            _loc5_ = _loc1_[_loc2_] as Array;
            if(_loc5_ && _loc5_.length >= 2)
            {
               _loc6_ = _loc5_[2];
               if(_loc6_ != null)
               {
                  _loc4_ = _loc6_;
                  this.m_tempAddArr.push(_loc4_);
                  _loc3_++;
               }
            }
            _loc2_++;
         }
         this.sortIcon();
         if(this.m_opened)
         {
            this.m_box.x = x - int((this.m_box.width - width) / 2);
            this.m_box.y = int(y + this.m_noticeTip.height);
            Global.g_SceneManager.addChildToScene(this.m_box,8);
         }
      }
      
      private function sortIcon() : void
      {
         var _loc2_:AddFriendItemMessage = null;
         var _loc3_:String = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.m_tempAddArr.length)
         {
            _loc3_ = this.m_tempAddArr[_loc1_];
            _loc2_ = new AddFriendItemMessage(_loc3_);
            _loc2_.y = _loc1_ * _loc2_.height;
            this.m_box.addChild(_loc2_);
            _loc1_++;
         }
      }
      
      private function openAddFriendPanel() : void
      {
         var _loc1_:String = this.m_data.values()[0][1];
         SocialControl.getInstance().openAddFriendMessageWindow(_loc1_);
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
   }
}

