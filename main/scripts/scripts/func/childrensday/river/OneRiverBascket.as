package func.childrensday.river
{
   import animation.ITween;
   import control.TweenControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.childrensday.ChildrensDayModule;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.utils.StringUtil;
   
   public class OneRiverBascket extends EventDispatcher implements ITween
   {
      
      private static const STATE_ZONGZI:int = 0;
      
      private static const STATE_REWARD:int = 1;
      
      private static const YSPEED:int = 7;
      
      private static const ROLL_SPEED:Number = 0.002;
      
      private static const A_COUNT:Number = 0.08;
      
      private var m_XSpeed:int;
      
      private var m_origionX:Number;
      
      private var m_origionY:Number;
      
      private var m_timeAdd:int = 0;
      
      private var m_content:MovieClip;
      
      private var m_mcIconHolder:MovieClip;
      
      private var m_btnBascket:F_button;
      
      private var m_textTime:F_label;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_index:int;
      
      private var m_itemData:RiverItemData;
      
      private var m_mcWater:MovieClip;
      
      private var m_currentShowState:int = -1;
      
      private var m_destinyX:Number;
      
      private var m_endX:Number;
      
      private var m_randomWalk:Boolean;
      
      private var m_randomSpeed:Number;
      
      private var m_speedUp:Number = 2;
      
      private var m_speedChange:Number = 0;
      
      public function OneRiverBascket(param1:int, param2:MovieClip)
      {
         super();
         this.m_index = param1;
         m_content = param2;
         m_origionX = m_content.x;
         m_origionY = m_content.y;
         m_XSpeed = (m_origionX + 2100) / 3 / 60 * 2;
         m_endX = -400 + m_origionX / 3;
         initName();
      }
      
      private function initName() : void
      {
         m_btnBascket = new F_button(m_content["fla_btnBascket"] as SimpleButton);
         m_textTime = new F_label(m_content["fla_textTime"] as TextField);
         m_mcIconHolder = m_content["fla_mcIconHolder"] as MovieClip;
         m_mcWater = m_content["fla_mcWater"] as MovieClip;
         m_mcWater.mouseEnabled = false;
         m_resetBitmap = new ResetBitmap();
         m_mcIconHolder.addChild(m_resetBitmap);
         this.m_mcIconHolder.mouseEnabled = false;
         m_btnBascket.addEventListener("click",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         ChildrensDayModule.getInstance().clickBascket(this.m_index);
      }
      
      public function setData(param1:RiverItemData) : void
      {
         m_itemData = param1;
         m_currentShowState = -1;
         if(m_itemData)
         {
            this.resetTime();
         }
         else
         {
            m_mcIconHolder.visible = false;
            this.m_textTime.text = "点击放入粽子";
         }
      }
      
      public function stopMovieClip() : void
      {
         this.m_mcWater.gotoAndStop(1);
         TweenControl.getInstance().removeTween(this);
      }
      
      public function startMovieClip() : void
      {
         m_speedChange = 3 * (Math.random() - 0.5);
         m_randomSpeed = this.m_XSpeed * (Math.random() - 0.5);
         this.m_mcWater.gotoAndPlay(1);
         TweenControl.getInstance().addTween(this);
         this.resetTime();
         if(m_currentShowState == 0)
         {
            if(this.m_content.x > this.m_destinyX)
            {
               this.m_content.x = this.m_destinyX;
            }
         }
         else if(this.m_content.x < -80)
         {
            this.m_content.x = -80 + 50 * Math.random();
         }
      }
      
      public function resetTime() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc1_:String = null;
         if(m_itemData)
         {
            _loc3_ = this.m_itemData.time + 60 - DateManage.getInstance().getTime().time / 1000;
            if(_loc3_ > 0)
            {
               if(_loc3_ > 60 / 2)
               {
                  m_randomWalk = true;
               }
               else
               {
                  m_destinyX = this.m_origionX - this.m_XSpeed * (60 / 2 - _loc3_);
                  m_randomWalk = false;
               }
               if(m_destinyX < this.m_endX)
               {
                  m_destinyX = this.m_endX;
               }
               _loc1_ = StringUtil.formToTimeString(_loc3_,":",":","",0);
               this.m_textTime.text = _loc1_;
               if(m_currentShowState != 0)
               {
                  m_currentShowState = 0;
                  _loc2_ = GameData.g_propList.getProp(m_itemData.zongziId);
                  this.showProp(_loc2_);
               }
            }
            else
            {
               this.m_textTime.text = "可领取";
               if(m_itemData.rewardInfo && m_currentShowState != 1)
               {
                  m_currentShowState = 1;
                  _loc2_ = GameData.g_propList.getProp(m_itemData.rewardInfo.rewardId);
                  _loc2_.curHeapNum = m_itemData.rewardInfo.rewardCount;
                  this.showProp(_loc2_);
               }
               m_destinyX = m_origionX;
            }
         }
         else
         {
            m_destinyX = m_origionX;
         }
      }
      
      private function showProp(param1:PropBaseData) : void
      {
         if(param1)
         {
            m_mcIconHolder.visible = true;
            this.m_resetBitmap.getBitmapDataByStr(param1.icon);
         }
         else
         {
            m_mcIconHolder.visible = false;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_timeAdd += param1;
         this.m_content.y = m_origionY + 7 * Math.sin(m_timeAdd * 0.002);
         this.resetTime();
         var _loc2_:Number = param1 * this.m_XSpeed / 1000;
         if(this.m_currentShowState == 0)
         {
            if(this.m_randomWalk)
            {
               if(this.m_content.x > 700)
               {
                  this.m_content.x = 700;
               }
               if(this.m_content.x < 200 && this.m_randomSpeed < 0 && this.m_speedUp < 0 || this.m_randomSpeed > this.m_XSpeed && this.m_speedUp > 0 || this.m_content.x > 600 && this.m_randomSpeed > 0 && this.m_speedUp > 0 || this.m_randomSpeed < -1 * this.m_XSpeed && this.m_speedUp < 0)
               {
                  this.m_speedUp *= -1;
                  this.m_speedChange *= -1;
               }
               if(this.m_speedUp > 5)
               {
                  this.m_speedChange = -0.08;
               }
               else if(this.m_speedUp < -5)
               {
                  this.m_speedChange = 0.08;
               }
               this.m_speedUp += this.m_speedChange;
               this.m_randomSpeed += this.m_speedUp * param1 / 1000;
               this.m_content.x += this.m_randomSpeed * param1 / 1000;
            }
            else if(this.m_content.x < this.m_endX)
            {
               this.m_content.x = this.m_endX;
            }
            else if(this.m_content.x > this.m_endX)
            {
               this.m_content.x -= _loc2_;
            }
         }
         else if(this.m_content.x != m_destinyX)
         {
            if(Math.abs(this.m_content.x - m_destinyX) <= _loc2_)
            {
               this.m_content.x = m_destinyX;
            }
            else if(this.m_content.x < m_destinyX)
            {
               this.m_content.x += _loc2_;
            }
            else
            {
               this.m_content.x -= _loc2_;
            }
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

