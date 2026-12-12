package ui.newGuide.panel
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.data.DataSkillControl;
   import control.data.DataSoulAvatarControl;
   import control.events.SkillEvent;
   import control.skill.ISkillAct;
   import control.skill.SkillHitTestControl;
   import control.skill.act.SkillAct;
   import control.skill.act.SkillActAccumulate;
   import control.skill.act.SkillActBullet;
   import control.skill.act.SkillActSelectPoint;
   import data.ActionData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.ShootData;
   import data.baseData.RolePosData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import render.IRenderItem;
   import render.item.Bullet4Story;
   import render.item.SceneEffect;
   import render.role.Monster4Story;
   import render.role.Player4Story;
   import wx.core.UIComponent;
   
   public class GuideSoulSkillAnimation extends UIComponent implements ITween
   {
      
      private var m_playerData:PlayerData;
      
      protected var m_playerImage:Player4Story;
      
      protected var m_monsterData:MonsterData;
      
      protected var m_monsterImage:Monster4Story;
      
      private var m_actSkillDic:Dictionary;
      
      private var m_actBulletDic:Dictionary;
      
      protected var m_bulletArr:Array;
      
      private var m_skillItemVec:Vector.<GuideSkillItem>;
      
      private var m_timeCount:int;
      
      private var m_skillIndex:int;
      
      private var m_skillDelayTimer:Timer;
      
      private var m_toBeDelaySkill:SkillData;
      
      private var m_isOnce:Boolean;
      
      private var m_soulId:int;
      
      private var m_needWait:Boolean;
      
      private var m_skinPreview:Boolean;
      
      private var m_monsterHurtAnimation:MonsterHurtAnimation;
      
      public function GuideSoulSkillAnimation(param1:int, param2:Vector.<GuideSkillItem>, param3:Boolean = false, param4:int = -2, param5:int = 0, param6:Boolean = false, param7:int = 0)
      {
         super();
         this.x = 100;
         this.y = 180;
         m_soulId = param1;
         this.m_skillItemVec = param2;
         m_actSkillDic = new Dictionary();
         m_playerData = new PlayerData();
         m_actBulletDic = new Dictionary();
         m_playerData.h = 0;
         m_playerData.name = DataSoulAvatarControl.getInstance().getSoulAvata(param1).name;
         m_playerData.id = 0;
         m_playerData.soulID = m_soulId;
         m_playerData.classID = m_soulId;
         m_playerData.suitSoulId = param7;
         m_playerData.updateAttr(225,param5);
         m_playerData.updateAttr(230,param4);
         m_playerData.modelId = 2;
         m_playerData.isReal = false;
         m_playerData.HP = 99999;
         m_playerData.maxHP = 99999;
         m_playerData.maxMP = 100;
         m_playerData.MP = 100;
         if(m_skillItemVec.length)
         {
            m_playerData.x = param2[0].desX;
            m_playerData.y = param2[0].desY;
         }
         m_playerData.panelDir = 1;
         m_playerData.actID = 1;
         m_isOnce = param3;
         m_needWait = param6;
         this.makePlayerImage();
      }
      
      public function set skinPreview(param1:Boolean) : void
      {
         m_skinPreview = param1;
      }
      
      public function checkFinish() : Boolean
      {
         return m_skillIndex >= m_skillItemVec.length;
      }
      
      public function setShadowScale(param1:Number) : void
      {
         if(m_playerImage)
         {
            m_playerImage.shadowScale = param1;
         }
      }
      
      public function addPoorMonster() : void
      {
         makeMonsterImage();
      }
      
      public function resetPlayerData() : void
      {
         m_skillIndex = 0;
         if(m_skillItemVec.length)
         {
            m_playerData.x = m_skillItemVec[0].desX;
            m_playerData.y = m_skillItemVec[0].desY;
         }
         m_playerData.panelDir = 1;
         if(m_playerData.soulID == 10183)
         {
            m_playerData.panelDir = -1;
         }
         m_playerData.actID = 1;
      }
      
      public function set isOnce(param1:Boolean) : void
      {
         m_isOnce = param1;
      }
      
      public function setSoulId(param1:int, param2:int = 0) : void
      {
         m_playerData.soulID = param1;
         m_playerData.classID = param1;
         m_playerData.suitSoulId = param2;
         m_playerData.suitBodyId = param2;
         m_playerImage.makeClassID();
         m_playerImage.hideSoulHalo();
      }
      
      public function setSkillVec(param1:Vector.<GuideSkillItem>) : void
      {
         this.end();
         this.m_skillItemVec = param1;
         if(this.m_skillItemVec.length > 0)
         {
            m_playerData.x = param1[0].desX;
            m_playerData.y = param1[0].desY;
         }
         m_skillIndex = 0;
      }
      
      protected function makeMonsterImage() : void
      {
         m_monsterData = new MonsterData();
         m_monsterData.h = m_playerData.h;
         m_monsterData.panelDir = -1;
         m_monsterData.name = "";
         m_monsterData.actID = 1;
         m_monsterData.classID = 420118;
         m_monsterData.x = m_playerData.x + 300;
         m_monsterData.y = m_playerData.y;
         m_monsterData.HP = 99999;
         m_monsterData.maxHP = 99999;
         m_monsterImage = new Monster4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_monsterImage.reset(m_monsterData);
         RenderControl.getInstance().addItem(m_monsterImage);
         this.addChild(m_monsterImage);
         m_monsterHurtAnimation = new MonsterHurtAnimation(m_monsterImage,m_monsterData);
      }
      
      protected function makePlayerImage() : void
      {
         m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_playerImage.reset(m_playerData);
         m_playerImage.stopRenderShadowAndName(false);
         m_playerImage.myNameState = -1;
         m_playerImage.makeClassID();
         m_playerImage.showName = false;
         this.addChild(m_playerImage);
      }
      
      public function resetMonster() : void
      {
         if(m_monsterHurtAnimation)
         {
            m_monsterHurtAnimation.beSafe();
         }
         else
         {
            makeMonsterImage();
         }
      }
      
      public function removeMonster() : void
      {
         if(m_monsterHurtAnimation)
         {
            this.removeChild(m_monsterImage);
            m_monsterHurtAnimation = null;
         }
      }
      
      public function start() : void
      {
         resetMonster();
         this.clear();
         m_skillIndex = 0;
         RenderControl.getInstance().addItem(m_playerImage);
         if(m_monsterImage)
         {
            RenderControl.getInstance().addItem(m_monsterImage);
         }
         if(this.m_skillItemVec && this.m_skillItemVec.length > 0)
         {
            m_playerData.x = this.m_skillItemVec[0].desX;
            m_playerData.y = this.m_skillItemVec[0].desY;
            this.playItem();
         }
      }
      
      public function onStand(param1:int = 1) : void
      {
         this.clear();
         RenderControl.getInstance().addItem(m_playerImage);
         m_playerData.panelDir = param1;
         m_playerData.actID = 1;
      }
      
      public function onWalk(param1:int = 1) : void
      {
         this.clear();
         RenderControl.getInstance().addItem(m_playerImage);
         m_playerData.panelDir = param1;
         m_playerData.actID = 2;
      }
      
      public function onSpectialAct(param1:int, param2:int = 1) : void
      {
         this.clear();
         RenderControl.getInstance().addItem(m_playerImage);
         m_playerData.panelDir = param2;
         var _loc3_:ActionData = DataActionControl.getInstance().getPlayerActionData("ACT_body",m_playerData.classID,m_playerData.suitBodyId,param1);
         if(!_loc3_)
         {
            m_playerData.actID = 1;
         }
         else
         {
            m_playerData.actID = param1;
         }
      }
      
      public function onSoulHalo(param1:int) : void
      {
         m_playerImage.showSoulHalo(param1);
      }
      
      public function onSoulWater(param1:int, param2:int) : void
      {
         m_playerImage.showSoulWater(param1,param2);
      }
      
      public function onMask(param1:int = 1) : void
      {
         this.clear();
         RenderControl.getInstance().addItem(m_playerImage);
         m_playerData.panelDir = param1;
         m_playerData.soulMaskId = 1;
         makePlayerImage();
      }
      
      public function onRunfootLeft() : void
      {
         this.clear();
         RenderControl.getInstance().addItem(m_playerImage);
         m_playerData.actID = 2;
      }
      
      public function onRunfootRight() : void
      {
         this.clear();
         RenderControl.getInstance().addItem(m_playerImage);
         m_playerData.actID = 2;
         _act = 50011;
         m_playerImage.addEffect(_act,_act,2,"ACT_movie");
      }
      
      public function onFoot(param1:MovieClip) : void
      {
         var _loc2_:IRenderItem = new SceneEffect(Global.g_ResourcesManager,DataActionControl.getInstance(),50011);
         m_playerData.actID = 2;
         RenderControl.getInstance().addItem(_loc2_);
         _loc2_.x = param1.x;
         _loc2_.y = param1.y + 100;
         param1.addChild(_loc2_);
      }
      
      public function end() : void
      {
         var _loc1_:ISkillAct = null;
         this.clear();
         if(m_monsterImage)
         {
            RenderControl.getInstance().removeItem(m_monsterImage);
            TweenControl.getInstance().removeTween(m_monsterHurtAnimation);
         }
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
         m_playerData.x = 0;
         m_playerData.y = 0;
         m_playerData.panelDir = 1;
         m_playerData.actID = 1;
         m_skillIndex = 0;
         m_playerImage.reset(m_playerData);
         m_playerImage.hideSoulWater();
      }
      
      private function playItem() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         this.killSkillAct(this.m_playerData);
         if(this.m_skillIndex >= this.m_skillItemVec.length)
         {
            this.m_skillIndex %= this.m_skillItemVec.length;
         }
         this.m_skillItemVec[this.m_skillIndex].start();
         switch(this.m_skillItemVec[this.m_skillIndex].type - 1)
         {
            case 0:
            case 3:
               this.m_playerImage.changeActId = true;
               this.playSkill(this.m_skillItemVec[this.m_skillIndex].skillId,this.m_skillItemVec[this.m_skillIndex].dir);
               break;
            case 1:
               this.m_playerImage.changeActId = true;
               this.m_playerData.actID = this.m_skillItemVec[this.m_skillIndex].skillId;
               this.m_playerData.panelDir = this.m_skillItemVec[this.m_skillIndex].dir;
               this.startCountDown(this.m_skillItemVec[this.m_skillIndex].time);
               this.m_playerImage.changeActId = false;
               refresh(0);
               break;
            case 2:
               this.m_playerImage.changeActId = true;
               this.m_playerData.actID = this.m_skillItemVec[this.m_skillIndex].skillId;
               this.startCountDown(this.m_skillItemVec[this.m_skillIndex].time);
               this.m_playerData.panelDir = this.m_skillItemVec[this.m_skillIndex].dir;
               refresh(0);
         }
         var _loc1_:ActionData = DataActionControl.getInstance().getPlayerActionData("ACT_body",m_playerData.classID,m_playerData.suitBodyId,m_playerData.actID);
         if(_loc1_)
         {
            _loc4_ = int(_loc1_.m_dStiff);
            _loc5_ = _loc1_.m_dIval;
            _loc2_ = 0;
            while(_loc2_ < _loc4_ - 1)
            {
               _loc3_ += _loc5_[_loc2_];
               _loc2_++;
            }
            if(m_isOnce && m_skillIndex + 1 >= this.m_skillItemVec.length)
            {
               m_skillIndex = this.m_skillItemVec.length;
            }
            else if(m_needWait)
            {
               m_skillIndex = m_skillIndex + 1;
            }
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
         if(m_skillDelayTimer)
         {
            this.m_skillDelayTimer.removeEventListener("timerComplete",onTimerComplete);
            this.m_skillDelayTimer.stop();
            this.m_skillDelayTimer = null;
            this.actSkillAll(m_toBeDelaySkill);
         }
      }
      
      private function actSkillAll(param1:SkillData) : void
      {
         var _loc2_:GuideFlyItem = null;
         var _loc3_:Object = null;
         if(m_skinPreview)
         {
            if(this.m_skillIndex > this.m_skillItemVec.length - 1)
            {
               this.m_skillIndex = this.m_skillItemVec.length - 1;
            }
         }
         if(this.m_skillItemVec[this.m_skillIndex].type != 1)
         {
            this.startCountDown(this.m_skillItemVec[this.m_skillIndex].time);
         }
         param1.prepareTime = 0;
         if(this.m_skillItemVec[this.m_skillIndex].bulletVec)
         {
            for each(_loc2_ in this.m_skillItemVec[this.m_skillIndex].bulletVec)
            {
               if(_loc2_.myPosition)
               {
                  _loc3_ = {
                     "x":this.m_playerData.x + _loc2_.position.x * _loc2_.dir,
                     "y":this.m_playerData.y + _loc2_.position.y,
                     "h":this.m_playerData.h + _loc2_.position.h
                  };
                  this.addBullet(_loc2_.id,_loc3_,_loc2_.dir);
               }
               else
               {
                  this.addBullet(_loc2_.id,_loc2_.position,_loc2_.dir);
               }
            }
         }
         this.actSkill(param1,this.m_playerData);
      }
      
      private function actSkill(param1:SkillData, param2:IroleData) : ISkillAct
      {
         param2.curSkillID = param1.id;
         param2.dir = 0;
         param2.jumpSpeedX = 0;
         killSkillAct(param2);
         var _loc3_:ISkillAct = getSkillAct(param1,param2);
         if(_loc3_)
         {
            _loc3_.addEventListener("complete",onSkillActComplete);
            _loc3_.act();
            if(m_monsterHurtAnimation)
            {
               _loc3_.addEventListener("enterFrame",onSkillHitTest);
            }
            m_actSkillDic[param2.id] = _loc3_;
            TweenControl.getInstance().addTween(_loc3_);
         }
         trace("现在playerdata是:",m_playerData.actID);
         return _loc3_;
      }
      
      private function onSkillHitTest(param1:Event) : void
      {
         var _loc2_:ISkillAct = param1.currentTarget as ISkillAct;
         if(SkillHitTestControl.getInstance().skillHitTest(m_playerData,m_monsterData,_loc2_.skillData))
         {
            _loc2_.removeEventListener("enterFrame",onSkillHitTest);
            m_monsterHurtAnimation.getSkillHurt(_loc2_.skillData.id,m_playerData);
         }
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
         if(m_skinPreview)
         {
            resetPlayerData();
         }
         TweenControl.getInstance().removeTween(this);
         if(m_isOnce && m_skillIndex >= this.m_skillItemVec.length)
         {
            return;
         }
         if(m_needWait == false)
         {
            m_skillIndex = m_skillIndex + 1;
            this.playItem();
         }
         else if(this.m_skillItemVec[0].skillId == 20210601 && m_skillIndex < this.m_skillItemVec.length)
         {
            this.playItem();
         }
      }
      
      private function addBullet(param1:int, param2:Object, param3:int) : void
      {
         var _loc4_:ShootData = DataSkillControl.getInstance().getShootSkillData(0,param1,this.m_playerData.id,param2,param3,0);
         if(_loc4_)
         {
            _loc4_.x += _loc4_.placeX * param3;
            _loc4_.y -= _loc4_.placeY;
            _loc4_.h += _loc4_.placeZ;
            this.makeBullet(_loc4_);
            actBullet(_loc4_);
         }
      }
      
      protected function makeBullet(param1:ShootData) : void
      {
         var _loc2_:Bullet4Story = new Bullet4Story(param1,Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         this.addChild(_loc2_);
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
         if(param1.isHung > 0)
         {
            (_loc2_ as SkillActBullet).forceSetHung(m_playerData);
         }
         m_actBulletDic[param1.id] = _loc2_;
         _loc2_.addEventListener("complete",onSkillActBulletComplete);
         if(m_monsterHurtAnimation)
         {
            _loc2_.addEventListener("startHistest",onShootHitTest);
         }
         TweenControl.getInstance().addTween(_loc2_);
      }
      
      private function onShootHitTest(param1:SkillEvent) : void
      {
         var _loc2_:ShootData = (param1.currentTarget as SkillActBullet).bulletData;
         if(SkillHitTestControl.getInstance().bulletHitTest(m_monsterData,_loc2_) && m_monsterHurtAnimation)
         {
            m_monsterHurtAnimation.getShootHurt(_loc2_.shootid,m_playerData);
         }
      }
      
      private function onSkillActBulletComplete(param1:Event) : void
      {
         var _loc2_:ISkillAct = param1.target as ISkillAct;
         _loc2_.removeEventListener("enterFrame",onShootHitTest);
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
      
      override public function destroy() : void
      {
         var _loc1_:Bullet4Story = null;
         TweenControl.getInstance().removeTween(this);
         this.killSkillAct(this.m_playerData);
         for each(_loc1_ in this.m_bulletArr)
         {
            if(_loc1_ && _loc1_.parent)
            {
               _loc1_.parent.removeChild(_loc1_);
            }
            _loc1_.destroy();
         }
         m_bulletArr = [];
         if(m_playerImage)
         {
            this.m_playerImage.destroy();
            m_playerImage = null;
         }
         super.destroy();
      }
      
      public function get playerData() : PlayerData
      {
         return this.m_playerData;
      }
   }
}

