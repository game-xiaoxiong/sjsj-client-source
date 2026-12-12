package ui.story.animation
{
   import animation.*;
   import cfg.*;
   import control.*;
   import flash.display.*;
   import flash.events.*;
   import flash.text.*;
   
   public final class GuideTextField extends Sprite implements ITween
   {
      
      private var m_text:TextField;
      
      private var m_goldcount:int;
      
      private var m_pricount:int;
      
      private var m_textList:Array;
      
      private var m_textColorfrom:TextFormat;
      
      private var m_keyList:Array;
      
      private var m_textDeftfrom:TextFormat;
      
      public function GuideTextField(param1:TextFormat = null)
      {
         super();
         m_textDeftfrom = param1;
         init();
      }
      
      private function init() : void
      {
         m_text = new TextField();
         m_text.mouseEnabled = false;
         m_text.width = 300;
         m_text.height = 300;
         m_text.multiline = true;
         m_text.wordWrap = true;
         addChild(m_text);
         if(!m_textDeftfrom)
         {
            m_textDeftfrom = new TextFormat();
            m_textDeftfrom.color = 16777215;
         }
         m_text.defaultTextFormat = m_textDeftfrom;
         m_textColorfrom = new TextFormat();
         m_textColorfrom.color = 267386880;
         m_textList = [];
         m_keyList = [];
         Global.g_SceneManager.addChildToScene(this,4);
         Global.g_Stage.addEventListener("click",onMouseClick,true,1000);
      }
      
      public function setDeftTextFormat(param1:uint, param2:int = 0) : void
      {
         m_textDeftfrom.color = param1;
         m_textDeftfrom.size = param2;
         if(param2 != 0)
         {
            m_textDeftfrom.size = param2;
         }
      }
      
      public function setKeyTextFormat(param1:uint, param2:int = 0) : void
      {
         m_textColorfrom.color = param1;
         if(param2 != 0)
         {
            m_textColorfrom.size = param2;
         }
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         if(DeactiveControl.getDeactivePanel().isOpen())
         {
            return;
         }
         TweenControl.getInstance().removeTween(this);
         var _loc2_:int = m_goldcount;
         while(m_textList && _loc2_ < m_textList.length)
         {
            refresh(1000);
            _loc2_++;
         }
         param1.stopImmediatePropagation();
         param1.stopPropagation();
      }
      
      public function addText(param1:String, param2:String) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         m_textList = param1.split("");
         var _loc7_:Array = param2.split(/,/);
         var _loc4_:int = 0;
         while(_loc4_ < _loc7_.length)
         {
            _loc3_ = param1.search(_loc7_[_loc4_]);
            _loc6_ = String(_loc7_[_loc4_]).length;
            _loc5_ = 0;
            while(_loc5_ < _loc6_)
            {
               this.m_keyList.push(_loc3_ + _loc5_);
               _loc5_++;
            }
            _loc4_++;
         }
         TweenControl.getInstance().addTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         m_pricount += param1;
         if(m_pricount > 50)
         {
            m_pricount = 0;
            m_text.appendText(m_textList[m_goldcount]);
            if(m_keyList.length > 0 && m_goldcount == m_keyList[0])
            {
               m_text.setTextFormat(m_textColorfrom,m_keyList[0]);
               m_keyList.shift();
            }
            else
            {
               m_text.setTextFormat(m_textDeftfrom,m_text.length - 1);
            }
            m_goldcount = m_goldcount + 1;
            if(m_goldcount == m_textList.length)
            {
               over();
            }
         }
      }
      
      private function over() : void
      {
         Global.g_Stage.removeEventListener("click",this.onMouseClick,true);
         TweenControl.getInstance().removeTween(this);
         dispatchEvent(new Event("complete"));
      }
      
      override public function set width(param1:Number) : void
      {
         m_text.width = param1;
      }
      
      override public function set height(param1:Number) : void
      {
         m_text.height = param1;
      }
      
      public function destroy() : void
      {
         if(parent)
         {
            parent.removeChild(this);
         }
         TweenControl.getInstance().removeTween(this);
         Global.g_Stage.removeEventListener("click",onMouseClick,true);
         m_keyList = null;
         m_text = null;
         m_textColorfrom = null;
         m_textDeftfrom = null;
         m_textList = null;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

