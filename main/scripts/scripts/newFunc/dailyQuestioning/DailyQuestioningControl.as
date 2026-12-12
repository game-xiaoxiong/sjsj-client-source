package newFunc.dailyQuestioning
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.player.RolePlayerControl;
   import control.skill.HitTestCampManage;
   import data.ActionData;
   import data.IDisplayData;
   import data.IroleData;
   import data.PlayerData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import render.role.Player;
   import utils.DateManage;
   
   public class DailyQuestioningControl implements ITween
   {
      
      private static var m_instance:DailyQuestioningControl;
      
      public static var BON_FIRE_AREA_WIDTH:int = 400;
      
      public static var BON_FIRE_AREA_HEIGHT:int = 250;
      
      public static var DANCE_FRAME_TOTAL:int = 10;
      
      public static var REWARD_MAX:int = 8;
      
      public static var BON_FIRE_POINT:Point = new Point(3120,430);
      
      public var statusEndTime:int;
      
      public var isOpen:Boolean = false;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:DailyQuestioningPanel;
      
      private var g_exchangeArr:Array;
      
      private var m_deltaTime:int = 0;
      
      public function DailyQuestioningControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : DailyQuestioningControl
      {
         if(!m_instance)
         {
            m_instance = new DailyQuestioningControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new DailyQuestioningPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         DailyQuestioningSend.requestBeastBagData();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function updateTime() : void
      {
         if(m_panel)
         {
            m_panel.refreshTime();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAskAward");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getQuestionDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function checkPlayerInBonFireArea(param1:PlayerData) : Boolean
      {
         var _loc2_:int = Math.abs(param1.x - BON_FIRE_POINT.x);
         var _loc3_:int = Math.abs(param1.y - BON_FIRE_POINT.y);
         return _loc2_ <= BON_FIRE_AREA_WIDTH && _loc3_ <= BON_FIRE_AREA_HEIGHT;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         if(!HitTestCampManage.getCompanionMap(1))
         {
            return;
         }
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_deltaTime >= 1000)
            {
               if(this.m_panel && this.m_panel.isPopUp)
               {
                  _loc2_ = DateManage.getInstance().getTime().time / 1000;
                  if(int(this.statusEndTime - _loc2_) <= 0 && int(this.statusEndTime - _loc2_) >= -2)
                  {
                     DailyQuestioningSend.requestBeastBagData();
                  }
                  else
                  {
                     this.update();
                  }
               }
               m_deltaTime = 0;
            }
         }
      }
      
      private function playBonFireDance(param1:Dictionary) : void
      {
         var _loc3_:IDisplayData = null;
         var _loc4_:Player = null;
         var _loc2_:ActionData = null;
         var _loc5_:int = new Date().getTime() / 1000;
         for each(_loc3_ in param1)
         {
            if(_loc3_ is IroleData)
            {
               if(_loc3_.id > 0)
               {
                  _loc4_ = RolePlayerControl.getInstance().getPlayer(_loc3_.id) as Player;
                  if((_loc4_.data.actID == 1 || _loc4_.data.actID == 4) && this.checkPlayerInBonFireArea(_loc4_.data))
                  {
                     _loc2_ = DataActionControl.getInstance().getPlayerActionData("ACT_body",_loc4_.data.classID,_loc4_.data.weaponSuitId,80);
                     if(_loc2_)
                     {
                        _loc4_.data.actID = 80;
                        _loc4_.data.panelDir = 1;
                     }
                     else
                     {
                        _loc4_.data.actID = 1;
                     }
                  }
               }
            }
         }
      }
   }
}

