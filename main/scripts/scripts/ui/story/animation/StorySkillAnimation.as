package ui.story.animation
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.data.DataSkillControl;
   import control.data.DataSoulAvatarControl;
   import control.skill.ISkillAct;
   import control.skill.act.SkillAct;
   import control.skill.act.SkillActAccumulate;
   import control.skill.act.SkillActBullet;
   import control.skill.act.SkillActSelectPoint;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.ShootData;
   import data.baseData.RolePosData;
   import data.skill.SkillData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import render.item.Bullet4Story;
   import render.role.Player4Story;
   import ui.newGuide.panel.GuideFlyItem;
   import ui.newGuide.panel.GuideSkillItem;
   import utils.FCopyObj;
   
   public class StorySkillAnimation extends EventDispatcher implements ITween
   {
      
      private var m_playerData:PlayerData;
      
      protected var m_playerImage:Player4Story;
      
      private var m_actSkillDic:Dictionary;
      
      private var m_actBulletDic:Dictionary;
      
      private var m_bulletArr:Array;
      
      private var m_skillItemVec:Vector.<GuideSkillItem>;
      
      private var m_timeCount:int;
      
      private var m_skillIndex:int;
      
      private var m_skillDelayTimer:Timer;
      
      private var m_toBeDelaySkill:SkillData;
      
      private var m_layer:Sprite;
      
      public function StorySkillAnimation(param1:int, param2:Vector.<GuideSkillItem>)
      {
         super();
         this.m_skillItemVec = param2;
         m_actSkillDic = new Dictionary();
         m_actBulletDic = new Dictionary();
         if(param1 == -1)
         {
            m_playerData = FCopyObj.clone(GameData.me);
         }
         else
         {
            m_playerData = new PlayerData();
            m_playerData.name = DataSoulAvatarControl.getInstance().getSoulAvata(param1).name;
            m_playerData.soulID = param1;
            m_playerData.classID = param1;
         }
         m_playerData.speed = 1000;
         m_playerData.h = 0;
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
         m_layer = Global.g_SceneManager.getStoryLayer();
         this.makePlayerImage();
      }
      
      protected function makePlayerImage() : void
      {
         m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_playerImage.reset(m_playerData);
         m_playerImage.stopRenderShadowAndName(false);
         if(m_playerData.id != GameData.g_id)
         {
            m_playerImage.myNameState = -1;
         }
         m_playerImage.makeClassID();
         staticCFG.pushSpriteList(m_playerImage);
         m_layer.addChild(m_playerImage);
      }
      
      public function start() : void
      {
         this.clear();
         RenderControl.getInstance().addItem(m_playerImage);
         if(this.m_skillItemVec[this.m_skillIndex])
         {
            this.m_playerData.x = this.m_skillItemVec[this.m_skillIndex].desX;
            this.m_playerData.y = this.m_skillItemVec[this.m_skillIndex].desY;
         }
         this.playItem();
      }
      
      public function end() : void
      {
         var _loc1_:ISkillAct = null;
         this.clear();
         RenderControl.getInstance().removeItem(m_playerImage);
         for each(_loc1_ in m_actBulletDic)
         {
            TweenControl.getInstance().removeTween(_loc1_);
            _loc1_.removeEventListener("complete",onSkillActBulletComplete);
            delete m_actBulletDic[_loc1_.bulletData.id];
            _loc1_.destroy();
         }
      }
      
      public function clear() : void
      {
         TweenControl.getInstance().removeTween(this);
         this.killSkillAct(this.m_playerData);
         m_playerData.panelDir = 1;
         m_playerData.actID = 1;
         m_skillIndex = 0;
         m_playerImage.reset(m_playerData);
      }
      
      private function playItem() : void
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
               m_playerImage.changeActId = true;
               this.playSkill(this.m_skillItemVec[this.m_skillIndex].skillId,this.m_skillItemVec[this.m_skillIndex].dir);
               break;
            case 1:
               m_playerImage.changeActId = true;
               this.m_playerData.actID = this.m_skillItemVec[this.m_skillIndex].skillId;
               this.m_playerData.panelDir = this.m_skillItemVec[this.m_skillIndex].dir;
               m_playerImage.changeActId = false;
               this.startCountDown(this.m_skillItemVec[this.m_skillIndex].time);
               this.actAllBullet();
               refresh(0);
               break;
            case 2:
               m_playerImage.changeActId = true;
               this.m_playerData.actID = this.m_skillItemVec[this.m_skillIndex].skillId;
               this.m_playerData.panelDir = this.m_skillItemVec[this.m_skillIndex].dir;
               m_playerImage.changeActId = false;
               this.startCountDown(this.m_skillItemVec[this.m_skillIndex].time);
               this.actAllBullet();
               refresh(0);
               break;
            case 4:
               this.actBulletByPosition(this.m_skillItemVec[this.m_skillIndex].desX,this.m_skillItemVec[this.m_skillIndex].desY);
         }
      }
      
      private function playSkill(param1:int, param2:int = 0, param3:RolePosData = null) : void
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
         if(this.m_skillItemVec[this.m_skillIndex].type != 1)
         {
            this.startCountDown(this.m_skillItemVec[this.m_skillIndex].time);
         }
         param1.prepareTime = 0;
         this.actSkill(param1,this.m_playerData);
         this.actAllBullet();
      }
      
      private function actAllBullet() : void
      {
         var _loc1_:GuideFlyItem = null;
         var _loc2_:Object = null;
         if(this.m_skillItemVec[this.m_skillIndex].bulletVec)
         {
            for each(_loc1_ in this.m_skillItemVec[this.m_skillIndex].bulletVec)
            {
               if(_loc1_.myPosition)
               {
                  _loc2_ = {
                     "x":this.m_playerData.x + _loc1_.position.x * _loc1_.dir,
                     "y":this.m_playerData.y + _loc1_.position.y,
                     "h":this.m_playerData.h + _loc1_.position.h
                  };
                  this.addBullet(_loc1_.id,_loc2_,_loc1_.dir);
               }
               else
               {
                  this.addBullet(_loc1_.id,_loc1_.position,_loc1_.dir);
               }
            }
         }
      }
      
      private function actBulletByPosition(param1:int, param2:int) : void
      {
         var _loc3_:GuideFlyItem = null;
         var _loc4_:Object = null;
         if(this.m_skillItemVec[this.m_skillIndex].bulletVec)
         {
            for each(_loc3_ in this.m_skillItemVec[this.m_skillIndex].bulletVec)
            {
               _loc4_ = {
                  "x":param1 + _loc3_.position.x * _loc3_.dir,
                  "y":param2 + _loc3_.position.y,
                  "h":_loc3_.position.h
               };
               this.addBullet(_loc3_.id,_loc4_,_loc3_.dir);
            }
         }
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
      
      private function addBullet(param1:int, param2:Object, param3:int) : void
      {
         var _loc4_:ShootData = DataSkillControl.getInstance().getShootSkillData(0,param1,this.m_playerData.id,param2,param3,0);
         _loc4_.x = _loc4_.x + _loc4_.placeX * param3;
         _loc4_.y -= _loc4_.placeY;
         _loc4_.h += _loc4_.placeZ;
         this.makeBullet(_loc4_);
         actBullet(_loc4_);
      }
      
      protected function makeBullet(param1:ShootData) : void
      {
         var _loc2_:Bullet4Story = new Bullet4Story(param1,Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_layer.addChild(_loc2_);
         _loc2_.addEventListener("complete",onBulletComplete);
         if(!this.m_bulletArr)
         {
            this.m_bulletArr = [];
         }
         this.m_bulletArr.push(_loc2_);
      }
      
      private function actBullet(param1:ShootData) : void
      {
         var _loc2_:ISkillAct = new SkillActBullet(param1);
         m_actBulletDic[param1.id] = _loc2_;
         _loc2_.addEventListener("complete",onSkillActBulletComplete);
         TweenControl.getInstance().addTween(_loc2_);
      }
      
      private function onSkillActBulletComplete(param1:Event) : void
      {
         var _loc2_:ISkillAct = param1.target as ISkillAct;
         TweenControl.getInstance().removeTween(_loc2_);
         _loc2_.removeEventListener("complete",onSkillActBulletComplete);
         delete m_actBulletDic[_loc2_.bulletData.id];
         _loc2_.destroy();
      }
      
      private function onBulletComplete(param1:Event) : void
      {
         var _loc2_:Bullet4Story = param1.target as Bullet4Story;
         _loc2_.removeEventListener("complete",onBulletComplete);
         _loc2_.destroy();
         if(_loc2_.self.parent)
         {
            _loc2_.self.parent.removeChild(_loc2_.self);
         }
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
         var _loc4_:int = 0;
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
         if(this.m_skillItemVec[m_skillIndex].type == 3)
         {
            m_playerData.y = this.m_skillItemVec[m_skillIndex].desY;
            _loc4_ = staticCFG.currentMoveXSpeed * param1 * m_playerData.speed * 0.001;
            _loc2_ = this.m_skillItemVec[m_skillIndex].desX - m_playerData.x;
            if(Math.abs(_loc2_) <= _loc4_)
            {
               m_playerData.x = this.m_skillItemVec[m_skillIndex].desX;
               TweenControl.getInstance().removeTween(this);
               _loc3_ = true;
            }
            else if(_loc2_ > 0)
            {
               m_playerData.x += _loc4_;
               m_playerData.dir = 1;
            }
            else
            {
               m_playerData.x -= _loc4_;
               m_playerData.dir = -1;
            }
         }
         if(_loc3_)
         {
            this.onTimeEnd();
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:ISkillAct = null;
         var _loc2_:Bullet4Story = null;
         TweenControl.getInstance().removeTween(this);
         this.killSkillAct(this.m_playerData);
         if(this.m_playerImage && this.m_playerImage.parent)
         {
            this.m_playerImage.parent.removeChild(this.m_playerImage);
            staticCFG.popSpriteList(m_playerImage);
         }
         for each(_loc1_ in m_actBulletDic)
         {
            TweenControl.getInstance().removeTween(_loc1_);
            _loc1_.removeEventListener("complete",onSkillActBulletComplete);
            delete m_actBulletDic[_loc1_.bulletData.id];
            _loc1_.destroy();
         }
         for each(_loc2_ in this.m_bulletArr)
         {
            if(_loc2_ && _loc2_.parent)
            {
               _loc2_.parent.removeChild(_loc2_);
            }
            _loc2_.destroy();
         }
         m_bulletArr = [];
         this.m_playerImage.destroy();
         m_playerImage = null;
      }
   }
}

