package ui.profile
{
   import animation.ITween;
   import control.TweenControl;
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.buff.IClientBuff;
   import control.data.DataMonsterControl;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.map.MonsterInfo;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import ui.base.UIFactory;
   import ui.options.OptionsControl;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   
   public class OtherProfile extends Sprite implements ITween
   {
      
      private const STAY_TIME:int = 3;
      
      private var m_nameText:TextField;
      
      private var m_HPMPView:Sprite;
      
      private var m_monsterHPView:CommonHPView;
      
      private var m_eliteMosHPView:CommonHPView;
      
      private var m_bossHPView:CommonHPView;
      
      private var m_stayTimer:Timer;
      
      private var m_buffList:Array;
      
      private var m_roleData:IroleData;
      
      private var m_monsterHeadBackGround:Bitmap;
      
      private var m_isMinus:Boolean;
      
      private var m_shouldRefresh:Boolean;
      
      private var m_counter:int;
      
      public function OtherProfile()
      {
         super();
         initBackground();
      }
      
      public function update(param1:IroleData) : void
      {
         var _loc4_:MonsterData = null;
         var _loc2_:MonsterInfo = null;
         var _loc3_:PlayerData = null;
         if(!param1)
         {
            return;
         }
         if(param1 is PlayerData)
         {
            return;
         }
         if(!m_roleData || m_roleData != param1)
         {
            this.m_roleData = param1;
            this.updateImg();
            this.m_nameText.text = m_roleData.name;
            this.m_nameText.filters = ColorTool.BLACK_BORDER;
            m_nameText.appendText("(Lv." + m_roleData.level + ")");
            if(param1 is PlayerData)
            {
               _loc3_ = param1 as PlayerData;
               if(_loc3_.IAmGP)
               {
                  this.m_nameText.htmlText = TextFieldUtil.getHtmlFont(m_roleData.name);
                  this.m_nameText.filters = TextFieldUtil.VipBorder;
               }
            }
            this.m_isMinus = false;
         }
         else
         {
            this.m_isMinus = true;
         }
         m_stayTimer.reset();
         if(m_roleData.HP <= 0)
         {
            m_stayTimer.start();
         }
         this.m_monsterHPView.visible = false;
         this.m_eliteMosHPView.visible = false;
         this.m_bossHPView.visible = false;
         m_nameText.visible = true;
         m_monsterHeadBackGround.visible = true;
         if(param1 is MonsterData)
         {
            m_monsterHeadBackGround.visible = true;
            _loc4_ = param1 as MonsterData;
            _loc2_ = DataMonsterControl.getInstance().getMonInfo(_loc4_.classID);
            if(_loc2_.bossType == 0)
            {
               this.m_monsterHPView.setHP(m_roleData.id,m_roleData.HP,m_roleData.maxHP,_loc2_.maxHpBar);
               this.m_monsterHPView.visible = true;
            }
            else if(_loc2_.bossType == 2)
            {
               this.m_eliteMosHPView.setHP(m_roleData.id,m_roleData.HP,m_roleData.maxHP,_loc2_.maxHpBar);
               this.m_eliteMosHPView.visible = true;
            }
            else if(_loc2_.bossType == 1)
            {
               this.m_bossHPView.setHP(m_roleData.id,m_roleData.HP,m_roleData.maxHP,_loc2_.maxHpBar);
               this.m_bossHPView.visible = true;
            }
            else if(_loc2_.bossType == 3)
            {
               this.stayCompleteHandler(null);
               return;
            }
         }
         this.updateBuffs();
         this.visible = true;
      }
      
      public function getProfileID() : int
      {
         if(m_roleData)
         {
            return m_roleData.id;
         }
         return 0;
      }
      
      private function updateImg() : void
      {
      }
      
      private function menuOptionsHandler(param1:MouseEvent) : void
      {
         if(m_roleData is MonsterData)
         {
            return;
         }
         m_stayTimer.reset();
         if(param1)
         {
            param1.stopPropagation();
         }
         OptionsControl.getInstance().showList(3,m_roleData);
         m_stayTimer.start();
      }
      
      private function updateBuffs() : void
      {
         m_shouldRefresh = true;
      }
      
      public function refresh(param1:int) : void
      {
         m_counter += param1;
         if(m_counter < 500)
         {
            return;
         }
         m_counter -= 500;
         if(m_shouldRefresh)
         {
            m_shouldRefresh = false;
            updateBuffsPeriod();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function updateBuffsPeriod() : void
      {
         var _loc6_:IBuff = null;
         var _loc4_:RoleBuffIcon = null;
         clearBuffs();
         if(!m_roleData.buffContainer)
         {
            this.setGhostMode(false);
            return;
         }
         var _loc5_:Dictionary = m_roleData.buffContainer.getAllBuff();
         if(!_loc5_)
         {
            this.setGhostMode(false);
            return;
         }
         m_buffList = [];
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc1_:Boolean = false;
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_.data.type == 29)
            {
               _loc1_ = true;
            }
            if(_loc6_ is AbsBuff && !(_loc6_ is IClientBuff) && _loc6_.data.icon.length > 0)
            {
               if(_loc2_ != 0 && _loc2_ % 8 == 0)
               {
                  _loc2_ = 0;
                  _loc3_++;
               }
               if(_loc6_ is AbsBuff)
               {
                  _loc4_ = getRoleBuffIcon(_loc6_ as AbsBuff);
               }
               if(_loc4_)
               {
                  _loc4_.x = 240 + (16 + 2) * _loc2_;
                  _loc4_.y = 10 + (16 + 2) * _loc3_;
                  addChild(_loc4_);
                  m_buffList.push(_loc4_);
                  _loc2_++;
               }
            }
         }
         this.setGhostMode(_loc1_);
      }
      
      private function setGhostMode(param1:Boolean) : void
      {
      }
      
      private function getRoleBuffIcon(param1:AbsBuff) : RoleBuffIcon
      {
         if(!param1 || !param1.data)
         {
            return null;
         }
         if(param1.data.icon.length == 0)
         {
            return null;
         }
         return new RoleBuffIcon(param1.data);
      }
      
      private function clearBuffs() : void
      {
         var _loc1_:RoleBuffIcon = null;
         if(!m_buffList)
         {
            return;
         }
         for each(_loc1_ in m_buffList)
         {
            if(_loc1_.parent)
            {
               removeChild(_loc1_);
            }
            _loc1_.destroy();
         }
         m_buffList = null;
      }
      
      public function destroy() : void
      {
         m_stayTimer.removeEventListener("timerComplete",stayCompleteHandler);
         clearBuffs();
         this.m_bossHPView.destroy();
         this.m_monsterHPView.destroy();
         this.m_eliteMosHPView.destroy();
         this.m_eliteMosHPView = null;
         this.m_bossHPView = null;
         this.m_monsterHPView = null;
         m_nameText = null;
         m_stayTimer = null;
         m_buffList = null;
         m_roleData = null;
      }
      
      private function stayCompleteHandler(param1:TimerEvent) : void
      {
         m_stayTimer.reset();
         OptionsControl.getInstance().hideList();
         visible = false;
      }
      
      public function onSwitchMap() : void
      {
         stayCompleteHandler(null);
         m_monsterHPView.visible = false;
         m_eliteMosHPView.visible = false;
         m_bossHPView.visible = false;
         m_nameText.visible = false;
         m_monsterHeadBackGround.visible = false;
      }
      
      private function initBackground() : void
      {
         var _loc1_:TextFormat = null;
         _loc1_ = new TextFormat(null,12,16777215,false);
         _loc1_.align = "left";
         m_nameText = TextFieldUtil.getCommonTextField();
         m_nameText.defaultTextFormat = _loc1_;
         m_nameText.x = 78;
         m_nameText.y = 3;
         this.m_HPMPView = new Sprite();
         this.m_HPMPView.x = 0;
         this.m_HPMPView.y = 28;
         this.m_bossHPView = new CommonHPView();
         this.m_bossHPView.defaultLineCount = 10;
         this.m_bossHPView.background = "SJ_Instance_BossHP_Frame";
         this.m_bossHPView.setText(16777215,16,655,6);
         this.m_bossHPView.pushHpBar("SJ_Instance_BossHP_Red");
         this.m_bossHPView.pushHpBar("SJ_Instance_BossHP_Yellow");
         this.m_bossHPView.pushHpBar("SJ_Instance_BossHP_Blue");
         this.m_bossHPView.pushHpBar("SJ_Instance_BossHP_Purple");
         this.m_monsterHPView = new CommonHPView();
         this.m_monsterHPView.defaultLineCount = 2;
         this.m_monsterHPView.background = "SJ_Instance_MonsterHP_Frame";
         this.m_monsterHPView.setText(16777215,12,355);
         this.m_monsterHPView.pushHpBar("SJ_Instance_MonsterHP_Red");
         this.m_monsterHPView.pushHpBar("SJ_Instance_MonsterHP_Yellow");
         this.m_eliteMosHPView = new CommonHPView();
         this.m_eliteMosHPView.defaultLineCount = 4;
         this.m_eliteMosHPView.background = "SJ_Instance_MonsterHP_Frame";
         this.m_eliteMosHPView.setText(16777215,12,355);
         this.m_eliteMosHPView.pushHpBar("SJ_Instance_MonsterHP_Red");
         this.m_eliteMosHPView.pushHpBar("SJ_Instance_MonsterHP_Yellow");
         this.m_eliteMosHPView.pushHpBar("SJ_Instance_MonsterHP_Blue");
         this.m_eliteMosHPView.pushHpBar("SJ_Instance_MonsterHP_Purple");
         this.m_eliteMosHPView.visible = false;
         this.m_bossHPView.visible = false;
         this.m_monsterHPView.visible = false;
         m_monsterHeadBackGround = UIFactory.getBitmap("SJ_Instance_Monster_NameArea");
         m_monsterHeadBackGround.visible = false;
         this.addChild(m_monsterHeadBackGround);
         this.addChild(m_HPMPView);
         this.addChild(m_nameText);
         this.m_HPMPView.addChild(m_bossHPView);
         this.m_HPMPView.addChild(m_eliteMosHPView);
         this.m_HPMPView.addChild(m_monsterHPView);
         m_stayTimer = new Timer(1000,3);
         m_stayTimer.addEventListener("timerComplete",stayCompleteHandler);
         mouseEnabled = false;
      }
      
      private function onShowClick(param1:MouseEvent) : void
      {
         if(!this.m_roleData || !(this.m_roleData is PlayerData))
         {
            return;
         }
         OptionsControl.getInstance().scanHandler(this.m_roleData);
      }
      
      private function onPkClick(param1:MouseEvent) : void
      {
         if(!this.m_roleData || !(this.m_roleData is PlayerData))
         {
            return;
         }
         OptionsControl.getInstance().singlePKHandler(this.m_roleData.id);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            TweenControl.getInstance().addTween(this);
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
   }
}

