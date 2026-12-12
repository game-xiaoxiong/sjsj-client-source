package func.kingdom.animation
{
   import animation.ITween;
   import cfg.Global;
   import control.RenderControl;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.data.DataSkillControl;
   import control.data.DataSoulAvatarControl;
   import control.skill.ISkillAct;
   import control.skill.act.SkillAct;
   import control.skill.act.SkillActAccumulate;
   import control.skill.act.SkillActSelectPoint;
   import data.IroleData;
   import data.PlayerData;
   import data.baseData.RolePosData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import render.role.Player4Story;
   import wx.core.UIComponent;
   
   public class KingdomSoulAnimation extends UIComponent implements ITween
   {
      
      private var m_playerData:PlayerData;
      
      protected var m_playerImage:Player4Story;
      
      private var m_soulId:int;
      
      private var m_skillDelayTimer:Timer;
      
      private var m_toBeDelaySkill:SkillData;
      
      private var m_skillIndex:int;
      
      private var m_actSkillDic:Dictionary;
      
      private var m_skillItemVec:Vector.<SkillItems>;
      
      private var m_timeCount:int;
      
      public function KingdomSoulAnimation(param1:int, param2:Vector.<SkillItems>)
      {
         super();
         m_soulId = param1;
         this.m_skillItemVec = param2;
         this.init();
      }
      
      private function init() : void
      {
         this.x = 50;
         this.y = 90;
         this.m_actSkillDic = new Dictionary();
         this.initPlayerData();
         this.initPlayer4Story();
      }
      
      private function initPlayerData() : void
      {
         m_playerData = new PlayerData();
         m_playerData.h = 0;
         m_playerData.name = DataSoulAvatarControl.getInstance().getSoulAvata(m_soulId).name;
         m_playerData.id = 0;
         m_playerData.soulID = m_soulId;
         m_playerData.classID = m_soulId;
         m_playerData.modelId = 2;
         m_playerData.isReal = false;
         m_playerData.HP = 99999;
         m_playerData.maxHP = 99999;
         m_playerData.maxMP = 100;
         m_playerData.MP = 100;
         m_playerData.x = 0;
         m_playerData.y = 0;
         m_playerData.panelDir = 1;
         m_playerData.actID = 1;
      }
      
      private function initPlayer4Story() : void
      {
         m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_playerImage.reset(m_playerData);
         m_playerImage.stopRenderShadowAndName(false);
         m_playerImage.myNameState = -1;
         m_playerImage.makeClassID();
         m_playerImage.showName = false;
         m_playerImage.height = 120;
         m_playerImage.width = 90;
         this.addChild(m_playerImage);
      }
      
      public function start() : void
      {
         this.clear();
         RenderControl.getInstance().addItem(this.m_playerImage);
         this.playItem();
      }
      
      public function end() : void
      {
         this.clear();
         RenderControl.getInstance().addItem(this.m_playerImage);
      }
      
      public function clear() : void
      {
         TweenControl.getInstance().removeTween(this);
         this.killSkillAct(this.m_playerData);
         m_playerData.x = 0;
         m_playerData.y = 0;
         m_playerData.panelDir = 1;
         m_playerData.actID = 1;
         m_skillIndex = 0;
         m_playerImage.reset(m_playerData);
      }
      
      public function playItem() : void
      {
         this.killSkillAct(this.m_playerData);
         if(this.m_skillIndex >= this.m_skillItemVec.length)
         {
            this.m_skillIndex %= this.m_skillItemVec.length;
         }
         switch(this.m_skillItemVec[this.m_skillIndex].type - 1)
         {
            case 0:
            case 3:
               this.playSkill(this.m_skillItemVec[this.m_skillIndex].skillId,this.m_skillItemVec[this.m_skillIndex].dir);
               break;
            case 1:
               this.m_playerData.actID = this.m_skillItemVec[this.m_skillIndex].skillId;
               this.m_playerData.panelDir = this.m_skillItemVec[this.m_skillIndex].dir;
               this.startCountDown(this.m_skillItemVec[this.m_skillIndex].time);
               refresh(0);
               break;
            case 2:
               this.m_playerData.actID = this.m_skillItemVec[this.m_skillIndex].skillId;
               this.startCountDown(this.m_skillItemVec[this.m_skillIndex].time);
               this.m_playerData.panelDir = this.m_skillItemVec[this.m_skillIndex].dir;
               refresh(0);
         }
      }
      
      public function playSkill(param1:int, param2:int = 0, param3:RolePosData = null) : void
      {
         var _loc5_:SkillData = null;
         var _loc4_:int = 0;
         if(!m_playerData)
         {
            return;
         }
         if(param2 != 0)
         {
            m_playerData.panelDir = param2;
         }
         if(param3)
         {
            m_playerData.x = param3.x;
            m_playerData.y = param3.y;
            m_playerData.h = param3.h;
         }
         _loc5_ = DataSkillControl.getInstance().readSimpleSkill(param1).clone();
         if(_loc5_.prepareTime > 0)
         {
            _loc4_ = _loc5_.prepareTime / 2;
            if(_loc4_ > 200)
            {
               _loc4_ = 200;
            }
            m_skillDelayTimer = new Timer(_loc4_,1);
            this.m_skillDelayTimer.addEventListener("timerComplete",onTimerComplete);
            this.m_skillDelayTimer.start();
            m_toBeDelaySkill = _loc5_;
            this.actSkill(_loc5_,m_playerData);
         }
         else
         {
            this.actSkillAll(_loc5_);
         }
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         this.m_skillDelayTimer.removeEventListener("timerComplete",onTimerComplete);
         this.m_skillDelayTimer.stop();
         this.m_skillDelayTimer = null;
         this.actSkillAll(m_toBeDelaySkill);
      }
      
      private function actSkillAll(param1:SkillData) : void
      {
         param1.prepareTime = 0;
         this.actSkill(param1,this.m_playerData);
      }
      
      private function actSkill(param1:SkillData, param2:IroleData) : ISkillAct
      {
         param2.curSkillID = param1.id;
         param2.dir = 0;
         param2.jumpSpeedX = 0;
         killSkillAct(param2);
         var _loc3_:ISkillAct = getSkillAct(param1,param2);
         _loc3_.addEventListener("complete",onSkillActComplete);
         _loc3_.act();
         m_actSkillDic[param2.id] = _loc3_;
         TweenControl.getInstance().addTween(_loc3_);
         trace("现在playerdata是:",m_playerData.actID);
         return _loc3_;
      }
      
      private function getSkillAct(param1:SkillData, param2:IroleData) : ISkillAct
      {
         var _loc3_:ISkillAct = null;
         var _loc4_:SkillData = null;
         switch(int(param1.type) - 1)
         {
            case 0:
            case 1:
            case 4:
            case 5:
            case 7:
            case 14:
            case 16:
               _loc4_ = null;
               _loc3_ = new SkillAct(param1,param2,null);
               break;
            case 3:
               _loc3_ = new SkillActAccumulate(param1,param2);
               break;
            case 6:
               _loc3_ = new SkillActSelectPoint(param1,param2);
         }
         return _loc3_;
      }
      
      private function killSkillAct(param1:IroleData) : void
      {
         if(m_actSkillDic[param1.id] != null)
         {
            TweenControl.getInstance().removeTween(m_actSkillDic[param1.id] as ISkillAct);
            (m_actSkillDic[param1.id] as ISkillAct).removeEventListener("complete",onSkillActComplete);
            (m_actSkillDic[param1.id] as ISkillAct).destroy();
            m_actSkillDic[param1.id] = null;
            delete m_actSkillDic[param1.id];
         }
      }
      
      private function onSkillActComplete(param1:Event) : void
      {
         var _loc2_:ISkillAct = param1.target as ISkillAct;
         var _loc3_:IroleData = _loc2_.target as IroleData;
         _loc3_.curSkillID = 0;
         killSkillAct(_loc3_);
         _loc3_.actID = 1;
         TweenControl.getInstance().removeTween(this);
         m_skillIndex = m_skillIndex + 1;
         this.playItem();
      }
      
      private function startCountDown(param1:int) : void
      {
         m_timeCount = param1;
         TweenControl.getInstance().addTween(this);
      }
      
      private function startTime() : void
      {
         TweenControl.getInstance().addTween(this);
      }
      
      private function onTimeEnd() : void
      {
         this.m_skillIndex++;
         this.playItem();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         if(this.m_skillItemVec[m_skillIndex].type == 1)
         {
            return;
         }
         this.m_timeCount -= param1;
         var _loc3_:Boolean = false;
         if(this.m_timeCount < 0)
         {
            TweenControl.getInstance().removeTween(this);
            _loc3_ = true;
         }
         if(_loc3_)
         {
            this.onTimeEnd();
         }
      }
      
      override public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         this.killSkillAct(this.m_playerData);
         if(m_playerImage)
         {
            this.m_playerImage.destroy();
            m_playerImage = null;
         }
         super.destroy();
      }
   }
}

