package ui.soul
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.TimeManage;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.data.DataSkillControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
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
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import render.item.Bullet4Story;
   import render.role.Player4Story;
   import ui.newGuide.panel.GuideFlyItem;
   import ui.newGuide.panel.GuideSkillItem;
   import ui.prompt.PromptControl;
   import uiComponent.window.ResetUIComponent;
   
   public class SoulForceUnleashedMovie extends ResetUIComponent implements ITween
   {
      
      private var m_mainView:MovieClip;
      
      private var m_addTimer:Boolean = false;
      
      private var m_playerData:PlayerData;
      
      private var m_playerImage:Player4Story;
      
      private var m_actSkillDic:Dictionary;
      
      private var m_actBulletDic:Dictionary;
      
      private var m_bulletArr:Array;
      
      private var m_guideSkillItem:GuideSkillItem;
      
      private var m_timeCount:int;
      
      private var m_skillDelayTimer:Timer;
      
      private var m_toBeDelaySkill:SkillData;
      
      private var m_image:ResetBitmap;
      
      private var m_sprite:Sprite;
      
      public function SoulForceUnleashedMovie()
      {
         super();
         m_actSkillDic = new Dictionary();
         m_playerData = new PlayerData();
         m_actBulletDic = new Dictionary();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Soul_SoulForceMovie") as MovieClip;
         m_image = new ResetBitmap();
         m_image.getBitmapDataByStr("scene_zhanhun_dukouzhuan");
         m_sprite = new Sprite();
         m_sprite.graphics.lineStyle();
         m_sprite.graphics.beginFill(16777215);
         m_sprite.graphics.drawRect(0,0,824,377);
         m_sprite.graphics.endFill();
         m_image.mask = m_sprite;
         m_image.mask.x = 10;
         m_image.mask.y = 20;
         addChild(m_image);
         addChild(m_image.mask);
         addElement(m_mainView);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["SoulForce"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:Vector.<GuideFlyItem> = undefined;
         super.createChildren();
         this.createPlayerData(GameData.me.soulID);
         _loc1_ = new Vector.<GuideFlyItem>();
         _loc1_.push(new GuideFlyItem(204304011,1,true,0,0,200,0));
         _loc1_.push(new GuideFlyItem(204304012,1,true,0,0,200,0));
         m_guideSkillItem = new GuideSkillItem();
         m_guideSkillItem.setSkillData(10390101,1);
         m_guideSkillItem.setFlyItemVec(_loc1_);
         start();
      }
      
      private function createPlayerData(param1:int) : void
      {
         if(m_playerData == null)
         {
            m_playerData = new PlayerData();
         }
         m_playerData.name = DataSoulAvatarControl.getInstance().getSoulAvata(param1).name;
         m_playerData.id = 0;
         m_playerData.soulID = param1;
         m_playerData.classID = param1;
         m_playerData.modelId = 2;
         m_playerData.isReal = false;
         m_playerData.HP = 99999;
         m_playerData.maxHP = 99999;
         m_playerData.MP = 100;
         m_playerData.maxMP = 100;
         m_playerData.x = 430;
         m_playerData.y = 300;
         m_playerData.h = 0;
         m_playerData.panelDir = 1;
         m_playerData.actID = 1;
         this.createPlayerImage();
      }
      
      private function createPlayerImage() : void
      {
         if(m_playerImage == null)
         {
            m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         m_playerImage.reset(m_playerData);
         m_playerImage.stopRenderShadowAndName(false);
         m_playerImage.myNameState = -1;
         m_playerImage.makeClassID();
         m_playerImage.showName = false;
         m_mainView.addChild(m_playerImage);
      }
      
      private function playSkill(param1:int, param2:int = 0, param3:RolePosData = null) : void
      {
         var _loc5_:SkillData = null;
         var _loc4_:int = 0;
         if(m_playerData == null)
         {
            return;
         }
         if(param2 != 0)
         {
            m_playerData.panelDir = param2;
         }
         if(param3 != null)
         {
            m_playerData.x = param3.x;
            m_playerData.y = param3.y;
            m_playerData.h = param3.h;
         }
         _loc5_ = DataSkillControl.getInstance().readSimpleSkill(param1).clone();
         if(_loc5_.prepareTime > 0)
         {
            _loc4_ = _loc5_.prepareTime >> 1;
            if(_loc4_ > 200)
            {
               _loc4_ = 200;
            }
            m_skillDelayTimer = new Timer(_loc4_,1);
            m_skillDelayTimer.addEventListener("timerComplete",onTimerComplete);
            m_skillDelayTimer.start();
            m_toBeDelaySkill = _loc5_;
            actSkill(_loc5_,m_playerData);
         }
         else
         {
            actSkillAll(_loc5_);
         }
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         m_skillDelayTimer.removeEventListener("timerComplete",onTimerComplete);
         m_skillDelayTimer.stop();
         m_skillDelayTimer = null;
         actSkillAll(m_toBeDelaySkill);
      }
      
      private function actSkillAll(param1:SkillData) : void
      {
         var _loc2_:GuideFlyItem = null;
         var _loc3_:Object = null;
         param1.prepareTime = 0;
         actSkill(param1,m_playerData);
         if(m_guideSkillItem.bulletVec != null)
         {
            for each(_loc2_ in m_guideSkillItem.bulletVec)
            {
               if(!_loc2_.myPosition)
               {
                  _loc3_ = {
                     "x":m_playerData.x + _loc2_.position.x * _loc2_.dir,
                     "y":m_playerData.y + _loc2_.position.y,
                     "h":m_playerData.h + _loc2_.position.h
                  };
                  addBullet(_loc2_.id,_loc3_,_loc2_.dir);
               }
               else
               {
                  addBullet(_loc2_.id,_loc2_.position,_loc2_.dir);
               }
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
         return _loc3_;
      }
      
      private function getSkillAct(param1:SkillData, param2:IroleData) : ISkillAct
      {
         var _loc3_:ISkillAct = null;
         switch(int(param1.type) - 1)
         {
            case 0:
            case 1:
            case 4:
            case 5:
            case 7:
            case 14:
            case 16:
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
      }
      
      private function addBullet(param1:int, param2:Object, param3:int) : void
      {
         var _loc4_:ShootData = DataSkillControl.getInstance().getShootSkillData(0,param1,m_playerData.id,param2,param3,0);
         _loc4_.x = _loc4_.x + _loc4_.placeX * param3;
         _loc4_.y -= _loc4_.placeY;
         _loc4_.h += _loc4_.placeZ;
         makeBullet(_loc4_);
         actBullet(_loc4_);
      }
      
      private function makeBullet(param1:ShootData) : void
      {
         var _loc2_:Bullet4Story = new Bullet4Story(param1,Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         addChild(_loc2_);
         _loc2_.addEventListener("complete",onBulletComplete);
         if(m_bulletArr == null)
         {
            m_bulletArr = [];
         }
         m_bulletArr.push(_loc2_);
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
         if(_loc2_.self.parent != null)
         {
            _loc2_.self.parent.removeChild(_loc2_.self);
         }
      }
      
      private function startCountDown(param1:int) : void
      {
         m_timeCount = param1;
         TweenControl.getInstance().addTween(this);
      }
      
      private function onTimeEnd() : void
      {
         playItem();
      }
      
      private function playItem() : void
      {
         killSkillAct(m_playerData);
         switch(m_guideSkillItem.type - 1)
         {
            case 0:
            case 3:
               playSkill(m_guideSkillItem.skillId,m_guideSkillItem.dir);
               break;
            case 1:
               m_playerData.actID = m_guideSkillItem.skillId;
               m_playerData.panelDir = m_guideSkillItem.dir;
               startCountDown(m_guideSkillItem.time);
               refresh(0);
               break;
            case 2:
               m_playerData.actID = m_guideSkillItem.skillId;
               startCountDown(m_guideSkillItem.time);
               m_playerData.panelDir = m_guideSkillItem.dir;
               refresh(0);
         }
      }
      
      private function start() : void
      {
         RenderControl.getInstance().addItem(m_playerImage);
         this.playItem();
      }
      
      private function end() : void
      {
         RenderControl.getInstance().removeItem(m_playerImage);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(m_guideSkillItem.type == 1)
         {
            return;
         }
         m_timeCount -= param1;
         var _loc3_:Boolean = false;
         if(m_timeCount < 0)
         {
            TweenControl.getInstance().removeTween(this);
            _loc3_ = true;
         }
         if(m_guideSkillItem.type == 3)
         {
            _loc4_ = (0.25 - (staticCFG.currentMoveXSpeed - 0.25) * (staticCFG.currentMoveXSpeed - 0.25)) * param1 * m_playerData.speed * 0.001;
            _loc2_ = m_guideSkillItem.desX - m_playerData.x;
            if(Math.abs(_loc2_) <= _loc4_)
            {
               m_playerData.x = m_guideSkillItem.desX;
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
            onTimeEnd();
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         if(m_addTimer == false)
         {
            m_addTimer = true;
            TimeManage.getInstance().add(3000,hide);
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:Bullet4Story = null;
         TweenControl.getInstance().removeTween(this);
         this.killSkillAct(m_playerData);
         for each(_loc1_ in m_bulletArr)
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
         m_addTimer = false;
         super.destroy();
      }
      
      override public function show() : void
      {
         super.show();
         this.createChildren();
      }
      
      override public function hide() : void
      {
         m_addTimer = false;
         PromptControl.getInstance().autoDestroyText("魂力解放完成！");
         TimeManage.getInstance().remove(hide);
         super.hide();
         this.end();
      }
   }
}

