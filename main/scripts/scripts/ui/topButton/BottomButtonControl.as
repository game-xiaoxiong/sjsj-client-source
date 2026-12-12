package ui.topButton
{
   import animation.ITween;
   import control.TweenControl;
   import data.GameData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import func.gradualOpen.GradualOpenModule;
   import utils.easing.TweenUtil;
   
   public class BottomButtonControl extends EventDispatcher implements ITween
   {
      
      public static const BUTTON_UNIFY:int = 0;
      
      public static const BUTTON_FRIEND:int = 1;
      
      public static const BUTTON_HANDBOOK:int = 2;
      
      public static const BUTTON_BARRACKS:int = 3;
      
      public static const BUTTON_ORBMENT:int = 4;
      
      public static const BUTTON_SKILL:int = 5;
      
      public static const BUTTON_PACKAGE:int = 6;
      
      public static const BUTTON_RECHARGE:int = 8;
      
      public static const BUTTON_TITLE:int = 7;
      
      public static const BUTTON_GPHONE:int = 9;
      
      public static const BUTTON_RANK:int = 10;
      
      public static const BUTTON_COUNT:int = 11;
      
      private static var g_instance:BottomButtonControl;
      
      private var m_buttonArr:Array;
      
      private var m_visibleArr:Array;
      
      private var m_backGround:MovieClip;
      
      private var m_targetId:int;
      
      private var m_offset:Number;
      
      public function BottomButtonControl()
      {
         super();
         if(g_instance)
         {
            throw Error("BottomButtonControl是单例");
         }
         init();
      }
      
      public static function getInstance() : BottomButtonControl
      {
         if(!g_instance)
         {
            g_instance = new BottomButtonControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_buttonArr = [];
         m_visibleArr = [];
      }
      
      public function resetPanel(param1:DisplayObjectContainer) : void
      {
         var _loc2_:int = 0;
         m_backGround = param1["fla_mcBackGround"] as MovieClip;
         m_buttonArr[1] = param1["fla_ButtonFriend"] as MovieClip;
         m_buttonArr[2] = param1["fla_ButtonHandbook"] as MovieClip;
         m_buttonArr[3] = param1["fla_ButtonBarracks"] as MovieClip;
         m_buttonArr[5] = param1["fla_ButtonSkill"] as MovieClip;
         m_buttonArr[6] = param1["fla_ButtonPackage"];
         m_buttonArr[8] = param1["fla_ButtonRecharge"] as MovieClip;
         m_buttonArr[9] = param1["fla_ButtonGP"] as MovieClip;
         m_buttonArr[9] = param1["fla_ButtonGP"] as MovieClip;
         m_buttonArr[7] = param1["fla_ButtonTitle"] as MovieClip;
         m_buttonArr[7] = param1["fla_ButtonTitle"] as MovieClip;
         m_buttonArr[10] = param1["fla_ButtonRank"] as MovieClip;
         _loc2_ = 0;
         while(_loc2_ < 11)
         {
            if(m_visibleArr[_loc2_] == null)
            {
               m_visibleArr[_loc2_] = true;
            }
            else
            {
               m_buttonArr[_loc2_].visible = false;
            }
            if(GameData.g_isClassicMode && _loc2_ == 10)
            {
               m_buttonArr[_loc2_].visible = false;
               m_backGround.x = 95;
            }
            _loc2_++;
         }
         resetPosition();
      }
      
      public function setButtonVisible(param1:int, param2:Boolean) : void
      {
         m_visibleArr[param1] = param2;
         if(m_buttonArr[param1])
         {
            m_buttonArr[param1].visible = param2;
            this.resetPosition();
         }
      }
      
      public function resetPosition() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 582;
         _loc2_ = 0;
         while(_loc2_ < 11)
         {
            if(m_buttonArr[_loc2_])
            {
               switch(_loc2_ - 3)
               {
                  case 0:
                     _loc1_ = 60;
                     break;
                  case 6:
                     _loc1_ = 52;
                     break;
                  default:
                     _loc1_ = 1 + m_buttonArr[_loc2_].width;
               }
               if(m_visibleArr[_loc2_] != null && m_visibleArr[_loc2_] == true)
               {
                  m_buttonArr[_loc2_].x = _loc3_ - m_buttonArr[_loc2_].width;
                  _loc3_ -= _loc1_;
               }
            }
            _loc2_++;
         }
         if(GameData.g_isClassicMode)
         {
            m_backGround.x = _loc3_ - _loc1_ + 80;
         }
         else
         {
            m_backGround.x = _loc3_ - 50;
         }
      }
      
      public function getButton(param1:int) : DisplayObject
      {
         var _loc2_:int = 0;
         _loc2_ = param1;
         while(_loc2_ >= 0)
         {
            if(m_buttonArr[_loc2_])
            {
               if(m_visibleArr[_loc2_] == null || m_visibleArr[_loc2_] == true)
               {
                  m_buttonArr[param1].x = m_buttonArr[_loc2_].x - m_buttonArr[param1].width - 2;
                  break;
               }
            }
            _loc2_--;
         }
         if(_loc2_ < 0)
         {
            m_buttonArr[param1].x = 475 - m_buttonArr[param1].width - 2;
         }
         return m_buttonArr[param1];
      }
      
      public function addButtonWithMovie(param1:int) : void
      {
         m_targetId = param1;
         m_offset = 0;
         TweenControl.getInstance().addTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Number = param1 * 0.08;
         m_offset += _loc2_;
         if(m_offset > m_buttonArr[m_targetId].width)
         {
            TweenControl.getInstance().removeTween(this);
            GradualOpenModule.getInstance().StopMovieStep3();
            setButtonVisible(m_targetId,true);
            (m_buttonArr[m_targetId] as MovieClip).alpha = 0;
            TweenUtil.tweenTo(m_buttonArr[m_targetId],1,{"alpha":1});
            return;
         }
         m_backGround.x -= _loc2_;
         _loc3_ = m_targetId;
         while(_loc3_ < 11)
         {
            if(m_buttonArr[_loc3_])
            {
               if(m_visibleArr[_loc3_] != null && m_visibleArr[_loc3_] == true)
               {
                  m_buttonArr[_loc3_].x -= _loc2_;
               }
            }
            _loc3_++;
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

