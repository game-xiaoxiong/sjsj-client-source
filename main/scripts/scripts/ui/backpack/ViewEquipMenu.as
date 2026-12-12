package ui.backpack
{
   import cfg.*;
   import event.*;
   import flash.display.*;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import ui.base.*;
   import wx.component.*;
   import wx.events.*;
   
   public class ViewEquipMenu extends Sprite
   {
      
      public static const DOWN_MENU_CHANGE:String = "DOWN_MENU_CHANGE";
      
      private var myTimer:Timer;
      
      protected var m_background:DisplayObject;
      
      private var m_textX:int;
      
      private var m_textY:int;
      
      private var _isMove:Boolean = false;
      
      protected var _Format1:TextFormat;
      
      protected var _Format2:TextFormat;
      
      public function ViewEquipMenu()
      {
         super();
         mouseEnabled = true;
         mouseChildren = true;
         tabEnabled = false;
         tabChildren = false;
         this.m_textX = 0;
         this.m_textY = 0;
         this.m_background = GlobalResource.getDisplayObject(GlobalResource.TOOLTIP);
         this.m_background.x = this.m_textX;
         this.m_background.y = this.m_textY;
         this.m_background.width = 89;
         myTimer = new Timer(3500,1);
         addChild(m_background);
         myTimer.addEventListener("timerComplete",this.onComplete);
         this.addEventListener("rollOver",parentRollOver);
         this.addEventListener("mouseMove",parentMoveOver);
      }
      
      private function parentRollOver(param1:MouseEvent) : void
      {
         myTimer.stop();
         this.addEventListener("rollOut",parentRollOut);
      }
      
      private function parentRollOut(param1:MouseEvent) : void
      {
         if(!_isMove)
         {
            return;
         }
         removeThis();
         this.removeEventListener("rollOut",parentRollOut);
      }
      
      private function parentMoveOver(param1:MouseEvent) : void
      {
         _isMove = true;
      }
      
      public function setTimer() : void
      {
         myTimer.start();
      }
      
      private function removeThis() : void
      {
         if(this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
      
      public function setBtn(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:XyTextButton = null;
         var _loc2_:int = int(param1.length);
         if(_loc2_ == 0)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new XyTextButton();
            _loc3_.setActualSize(79,18);
            _loc3_.x = 5;
            _loc3_.y = _loc4_ * 22 + 12;
            _loc3_.labelText = param1[_loc4_].toString();
            _loc3_.name = "b_" + _loc4_;
            addChild(_loc3_);
            _loc3_.addEventListener("click",btnClickHandler);
            _loc4_++;
         }
         m_background.height = 20 + _loc2_ * 22;
      }
      
      protected function btnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = param1.target.name.split("_");
         this.dispatchEvent(new ParameterEvent("DOWN_MENU_CHANGE",int(_loc2_[1])));
         removeThis();
      }
      
      private function onComplete(param1:TimerEvent) : void
      {
         removeThis();
      }
      
      public function stopNow() : void
      {
         removeThis();
      }
   }
}

