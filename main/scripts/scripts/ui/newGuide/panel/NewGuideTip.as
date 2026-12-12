package ui.newGuide.panel
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.pass.alive.AlivePanelControl;
   import control.player.RoleMonsterControl;
   import data.GameData;
   import data.MonsterData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.guide.Send;
   import render.role.Monster;
   import ui.mainUI.MainUIContorl;
   import ui.newGuide.NewGuideControl;
   import ui.newGuide.NewGuideDataControl;
   import ui.newGuide.OneGuideData;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.story.StoryAddGuideToPlayerControl;
   import wx.core.UIComponent;
   
   public class NewGuideTip extends UIComponent
   {
      
      private var m_listener:int;
      
      private var m_data:OneGuideData;
      
      private var m_arrows:GuideArrows;
      
      private var m_mask:Sprite;
      
      private var m_specialArr:Array;
      
      private var m_timeTimer:Timer;
      
      private var m_maskFrame:MovieClip;
      
      private var m_mcInnerFrame:MovieClip;
      
      private var m_toOver:Boolean;
      
      public function NewGuideTip(param1:OneGuideData = null)
      {
         super();
         this.layer = 9;
         m_arrows = new GuideArrows();
         m_maskFrame = Global.g_ResourcesManager.getResForDisObj("SJ_Guide_Mask_Frame") as MovieClip;
         m_mcInnerFrame = m_maskFrame["fla_mcInnerFrame"] as MovieClip;
         this.m_mask = new Sprite();
         this.m_mask.addChild(this.m_maskFrame);
         this.addChild(m_mask);
         this.addChild(m_arrows);
         this.resetData(param1);
         this.mouseEnabled = false;
         this.closeByEsc = false;
      }
      
      public function resetData(param1:OneGuideData) : void
      {
         this.clear();
         if(!param1)
         {
            this.m_data = null;
            return;
         }
         if(param1.type != 2)
         {
            throw new Error("设置指引聊天框时类型不对啊！");
         }
         this.m_data = param1;
         resetGuideData(this.m_data);
         if(this.m_data.text != "")
         {
            this.m_arrows.setText(this.m_data.text,this.m_data.catStep,this.m_data.hint);
            this.m_arrows.x = this.m_data.headX;
            this.m_arrows.y = this.m_data.headY;
            this.m_arrows.dir = this.m_data.headDir;
            this.m_arrows.visible = true;
            this.m_arrows.showConfirm();
         }
         else
         {
            m_arrows.visible = false;
            m_arrows.showConfirm();
         }
         this.checkSpecial();
      }
      
      private function resetGuideData(param1:OneGuideData) : void
      {
         if(!GameData.g_isClassicMode)
         {
            switch(param1.tipType)
            {
               case 1:
                  param1.hint = "点击开始热血对战";
                  param1.headDir = GameData.me.panelDir;
                  break;
               case 7:
                  param1.hint = "点击进入猎魂殿";
                  param1.headDir = GameData.me.panelDir;
                  break;
               case 29:
                  param1.headX = 270;
                  param1.headY = -7;
            }
         }
      }
      
      override public function show() : void
      {
         if(!this.initMakeSure())
         {
            if(this.m_specialArr["false"])
            {
               NewGuideControl.getInstance().jumpTo(int(this.m_specialArr["false"]));
               return;
            }
            throw new Error("没有设置新手引导条件不满足的情况！index[" + this.m_data.index + "]");
         }
         m_toOver = false;
         super.show();
         this.clear();
         this.initListener();
         this.initTime();
         this.initPlayerGuide();
         this.initMask();
         this.initRelive();
         this.initPassTalk();
         this.initStopKey();
         if(m_toOver)
         {
            this.onComplete();
         }
      }
      
      private function checkSpecial() : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = null;
         m_specialArr = [];
         var _loc1_:Array = this.m_data.special.split(";");
         for each(_loc3_ in _loc1_)
         {
            _loc2_ = _loc3_.split(":");
            m_specialArr[_loc2_[0]] = _loc2_[1];
         }
      }
      
      private function clear() : void
      {
         this.removeListener();
         m_maskFrame.stop();
         if(this.m_timeTimer)
         {
            this.m_timeTimer.stop();
            m_timeTimer.removeEventListener("timerComplete",onTimeTimer);
            this.m_timeTimer = null;
         }
         StoryAddGuideToPlayerControl.getInstance().clear();
         staticCFG.guideStopKey = false;
         Global.g_LocalEvents.removeEventListener("NEW_GUIDE_DEAD_IN_PASS",onDeadInPass);
      }
      
      override public function hide() : void
      {
         m_arrows.visible = false;
         super.hide();
      }
      
      private function initTime() : void
      {
         var _loc1_:int = 0;
         if(this.m_specialArr["time"])
         {
            _loc1_ = int(this.m_specialArr["time"]);
            this.m_timeTimer = new Timer(_loc1_,1);
            this.m_timeTimer.start();
            this.m_timeTimer.addEventListener("timerComplete",onTimeTimer);
         }
      }
      
      private function initPlayerGuide() : void
      {
         var _loc1_:int = 0;
         if(this.m_specialArr["playerGuide"])
         {
            _loc1_ = int(this.m_specialArr["playerGuide"]);
            StoryAddGuideToPlayerControl.getInstance().showPlayerGuide(_loc1_);
         }
      }
      
      private function initMask() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         this.m_mask.graphics.clear();
         this.m_maskFrame.gotoAndStop(1);
         this.m_maskFrame.visible = false;
         if(this.m_data.hasMask)
         {
            _loc2_ = this.m_data.maskX;
            _loc3_ = this.m_data.maskY;
            _loc4_ = this.m_data.maskWidth;
            _loc5_ = this.m_data.maskHeight;
            if(this.m_data.tipType == 1)
            {
               _loc2_ = (MainUIContorl.getInstance().btnHunterSoul as SimpleButton).parent.x;
               _loc3_ = (MainUIContorl.getInstance().btnHunterSoul as SimpleButton).parent.y;
               _loc4_ = (MainUIContorl.getInstance().btnHunterSoul as SimpleButton).parent.width;
               _loc5_ = (MainUIContorl.getInstance().btnHunterSoul as SimpleButton).parent.height;
               this.m_arrows.x = _loc2_ - 325;
               this.m_arrows.y = _loc3_ + _loc5_ / 2 - 80;
            }
            else if(this.m_data.tipType == 7)
            {
               _loc2_ = (MainUIContorl.getInstance().btnSoul as SimpleButton).parent.x;
               _loc3_ = (MainUIContorl.getInstance().btnSoul as SimpleButton).parent.y;
               _loc4_ = (MainUIContorl.getInstance().btnSoul as SimpleButton).parent.width;
               _loc5_ = (MainUIContorl.getInstance().btnSoul as SimpleButton).parent.height;
               this.m_arrows.x = _loc2_ - 325;
               this.m_arrows.y = _loc3_ + _loc5_ / 2 - 80;
            }
            else if(this.m_data.tipType == 2001)
            {
               _loc2_ = (MainUIContorl.getInstance().btnAdventure as SimpleButton).parent.x;
               _loc3_ = (MainUIContorl.getInstance().btnAdventure as SimpleButton).parent.y;
               _loc4_ = (MainUIContorl.getInstance().btnAdventure as SimpleButton).parent.width;
               _loc5_ = (MainUIContorl.getInstance().btnAdventure as SimpleButton).parent.height;
               this.m_arrows.x = _loc2_ - 325;
               this.m_arrows.y = _loc3_ + _loc5_ / 2 - 80;
            }
            if(this.m_data.tipType != 2001)
            {
               if(_loc4_ == 0 || _loc5_ == 0)
               {
                  this.m_mask.graphics.beginFill(0,0.5);
                  this.m_mask.graphics.drawRect(0,0,1000,560);
                  this.m_mask.graphics.endFill();
               }
               else
               {
                  if(!GameData.g_isClassicMode)
                  {
                     switch(this.m_data.tipType)
                     {
                        case 1:
                        case 7:
                           _loc1_ = [];
                           if(this.m_data.tipType == 1)
                           {
                              _loc1_ = getGuideMonster(2000075);
                           }
                           else
                           {
                              _loc1_ = getGuideMonster(2000074);
                           }
                           if(_loc1_ && _loc1_.length > 0)
                           {
                              _loc4_ = _loc1_[2] + 10;
                              _loc5_ = _loc1_[3] + 20;
                              _loc2_ = _loc1_[0] - _loc4_ / 2 + 8;
                              _loc3_ = _loc1_[1] - _loc5_ + 5;
                              this.m_data.headX = _loc2_ - this.m_data.headDir * _loc4_;
                              this.m_arrows.x = this.m_data.headX;
                              this.m_arrows.y = _loc3_ + _loc5_ / 20;
                           }
                           break;
                        case 29:
                           _loc2_ = 105;
                           _loc3_ = 38;
                           _loc4_ = 160;
                           _loc5_ = 60;
                     }
                  }
                  this.m_mask.graphics.beginFill(0,0.5);
                  this.m_mask.graphics.drawRect(0,0,1000,560);
                  this.m_mask.graphics.drawRect(_loc2_,_loc3_,_loc4_,_loc5_);
                  this.m_mask.graphics.endFill();
                  if(this.m_data.maskAlpha >= 0)
                  {
                     this.m_mask.graphics.beginFill(0,this.m_data.maskAlpha / 100);
                     this.m_mask.graphics.drawRect(_loc2_,_loc3_,_loc4_,_loc5_);
                     this.m_mask.graphics.endFill();
                  }
                  this.m_maskFrame.x = _loc2_;
                  this.m_maskFrame.y = _loc3_;
                  if(m_mcInnerFrame)
                  {
                     this.m_mcInnerFrame.width = _loc4_ + 6;
                     this.m_mcInnerFrame.height = _loc5_ + 6;
                  }
                  this.m_maskFrame.play();
                  this.m_maskFrame.visible = true;
               }
            }
         }
      }
      
      private function getGuideMonster(param1:int) : Array
      {
         var _loc5_:Monster = null;
         var _loc2_:Array = null;
         var _loc3_:Point = null;
         _loc2_ = [0,0,0,0];
         var _loc4_:MonsterData = GameData.g_monsterList.getMonsterByType(param1);
         if(_loc4_)
         {
            _loc5_ = RoleMonsterControl.getInstance().getMonster(_loc4_.id) as Monster;
            _loc2_ = _loc5_.getMonsterWidthAndHeight();
            _loc3_ = new Point(0,0);
            _loc3_ = _loc5_.localToGlobal(_loc3_);
            return [_loc3_.x,_loc3_.y,_loc2_[0],_loc2_[1]];
         }
         return _loc2_;
      }
      
      private function initRelive() : void
      {
         if(this.m_specialArr["relive"])
         {
            Global.g_LocalEvents.addEventListener("NEW_GUIDE_DEAD_IN_PASS",onDeadInPass);
         }
      }
      
      private function initPassTalk() : void
      {
         if(this.m_specialArr["passTalk"])
         {
            this.m_arrows.visible = false;
            NewGuideControl.getInstance().showPassTalk(this.m_data.speakerName,this.m_data.text,this.m_data.hint,this.m_data.headPic,this.m_data.headX,this.m_data.headY,6000);
         }
      }
      
      private function initStopKey() : void
      {
         if(this.m_specialArr["stopKey"])
         {
            staticCFG.guideStopKey = true;
         }
      }
      
      private function initMakeSure() : Boolean
      {
         if(this.m_specialArr["makeSure"])
         {
            switch(int(this.m_specialArr["makeSure"]) - 1)
            {
               case 0:
                  if(GameData.me.token_num > 0)
                  {
                     return true;
                  }
                  return false;
            }
         }
         return true;
      }
      
      private function onTimeTimer(param1:TimerEvent) : void
      {
         this.m_timeTimer.stop();
         m_timeTimer.removeEventListener("timerComplete",onTimeTimer);
         this.m_timeTimer = null;
         m_arrows.visible = false;
      }
      
      private function initListener() : void
      {
         this.m_listener = this.m_data.tipType;
         trace("注册GuideTip监听事件[",m_listener,"]");
         switch(m_listener)
         {
            case 1:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_HUNTER_SOUL",onGameEventCase);
               break;
            case 2:
               this.addEventListener("click",onEventCase);
               if(this.m_arrows)
               {
                  this.m_arrows.showConfirm();
               }
               break;
            case 3:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_HUNTER_SOUL_PRESS_START",onGameEventCase);
               break;
            case 4:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_FIGHT_LOADING_CLOSE",onGameEventCase);
               break;
            case 5:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_HUNTER_SOUL_RETURN",onGameEventCase);
               break;
            case 6:
               if(ModuleManager.getInstance().isOpen(StaticModule.name_HunterSoul))
               {
                  Global.g_LocalEvents.addEventListener("NEW_GUIDE_CLOSE_HUNTER_SOUL",onGameEventCase);
               }
               else
               {
                  m_toOver = true;
               }
               break;
            case 7:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_PALACE",onGameEventCase);
               break;
            case 8:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_CATCH_SOUL",onGameEventCase);
               break;
            case 9:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_GIVE_WINE",onGameEventCase);
               break;
            case 10:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_CATCH_SOUL",onGameEventCase);
               break;
            case 11:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_CATCH_SOUL_ANIMATION_COMPLETE",onGameEventCase);
               break;
            case 12:
               if(ModuleManager.getInstance().isOpen(StaticModule.name_SoulPalace) || Boolean(ModuleManager.getInstance().isOpen(StaticModule.name_SoulCatch)))
               {
                  Global.g_LocalEvents.addEventListener("NEW_GUIDE_ClOSE_PALACE",onGameEventCase);
               }
               else
               {
                  m_toOver = true;
               }
               break;
            case 13:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_WORLD_MAP",onGameEventCase);
               break;
            case 14:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_CLICK_CITY_BUTTON",onGameEventCase);
               break;
            case 15:
               Global.g_LocalEvents.addEventListener("GUIDE_DREAM_CHOOSE_OPEN",onGameEventCase);
               break;
            case 16:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_SORT_BACKPACK",onGameEventCase);
               break;
            case 17:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_EQUIP_SOUL_BALL",onGameEventCase);
               break;
            case 18:
               Global.g_LocalEvents.addEventListener("GUIDE_CONFIRM_EQUIP_ITEM",onGameEventCase);
               break;
            case 19:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_MAKE_SOUL",onGameEventCase);
               break;
            case 20:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_CLICK_MERGE_SOUL",onGameEventCase);
               break;
            case 21:
               Global.g_LocalEvents.addEventListener("GUIDE_CLICK_MAKE_SOUL",onGameEventCase);
               break;
            case 22:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_MAKE_SOUL_COMPLETE",onGameEventCase);
               break;
            case 23:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_CLOSE_MAKE_SOUL",onGameEventCase);
               break;
            case 24:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_CLOSE_FEED_PANEL",onGameEventCase);
               break;
            case 25:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_BACKPACK_CLICK_EQUIP",onGameEventCase);
               break;
            case 26:
               Global.g_LocalEvents.addEventListener("GUIDE_CLOSE_TASK_PANEL",onGameEventCase);
               break;
            case 27:
               Global.g_LocalEvents.addEventListener("GUIDE_DREAM_CHOOSE_SELECT",onGameEventCase);
               break;
            case 28:
               Global.g_LocalEvents.addEventListener("GUIDE_DREAM_CHOOSE_SELECT2",onGameEventCase);
               break;
            case 29:
               Global.g_LocalEvents.addEventListener("GUIDE_CHOOSE_SOUL_BUTTON",onGameEventCase);
               break;
            case 1001:
               m_arrows.addEventListener("click",onEventCase);
               Global.g_LocalEvents.addEventListener("Click_Orbment_Panel",onGameEventCase);
               break;
            case 2001:
               Global.g_LocalEvents.addEventListener("OPEN_ADVENTURE_MAP",onGameEventCase);
               break;
            case 2011:
               if(!SoulSkillControl.getInstance().isPanelOpen)
               {
                  Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_SKILL_PANEL",onGameEventCase);
               }
               else
               {
                  m_toOver = true;
               }
               break;
            case 2012:
               Global.g_Stage.addEventListener("click",onEventCase);
               break;
            case 3001:
               Global.g_Stage.addEventListener("click",onEventCase);
               break;
            case 4001:
            case 5001:
            case 6001:
               Global.g_LocalEvents.addEventListener("Click_Orbment_Panel",onGameEventCase);
         }
      }
      
      private function removeListener() : void
      {
         if(m_listener == 0)
         {
            return;
         }
         trace("清除GuideTip监听事件[",m_listener,"]");
         switch(m_listener)
         {
            case 1:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OPEN_HUNTER_SOUL",onGameEventCase);
               break;
            case 2:
               this.removeEventListener("click",onEventCase);
               break;
            case 3:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_HUNTER_SOUL_PRESS_START",onGameEventCase);
               break;
            case 4:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_FIGHT_LOADING_CLOSE",onGameEventCase);
               break;
            case 5:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_HUNTER_SOUL_RETURN",onGameEventCase);
               break;
            case 6:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_CLOSE_HUNTER_SOUL",onGameEventCase);
               break;
            case 7:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OPEN_PALACE",onGameEventCase);
               break;
            case 8:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OPEN_CATCH_SOUL",onGameEventCase);
               break;
            case 9:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OPEN_GIVE_WINE",onGameEventCase);
               break;
            case 10:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_CATCH_SOUL",onGameEventCase);
               break;
            case 11:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_CATCH_SOUL_ANIMATION_COMPLETE",onGameEventCase);
               break;
            case 12:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_ClOSE_PALACE",onGameEventCase);
               break;
            case 13:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OPEN_WORLD_MAP",onGameEventCase);
               break;
            case 14:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_CLICK_CITY_BUTTON",onGameEventCase);
               break;
            case 15:
               Global.g_LocalEvents.removeEventListener("GUIDE_DREAM_CHOOSE_OPEN",onGameEventCase);
               break;
            case 16:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_SORT_BACKPACK",onGameEventCase);
               break;
            case 17:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_EQUIP_SOUL_BALL",onGameEventCase);
               break;
            case 18:
               Global.g_LocalEvents.removeEventListener("GUIDE_CONFIRM_EQUIP_ITEM",onGameEventCase);
               break;
            case 19:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OPEN_MAKE_SOUL",onGameEventCase);
               break;
            case 20:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_CLICK_MERGE_SOUL",onGameEventCase);
               break;
            case 21:
               Global.g_LocalEvents.removeEventListener("GUIDE_CLICK_MAKE_SOUL",onGameEventCase);
               break;
            case 22:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_MAKE_SOUL_COMPLETE",onGameEventCase);
               break;
            case 23:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_CLOSE_MAKE_SOUL",onGameEventCase);
               break;
            case 24:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_CLOSE_FEED_PANEL",onGameEventCase);
               break;
            case 25:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_BACKPACK_CLICK_EQUIP",onGameEventCase);
               break;
            case 26:
               Global.g_LocalEvents.removeEventListener("GUIDE_CLOSE_TASK_PANEL",onGameEventCase);
               break;
            case 27:
               Global.g_LocalEvents.removeEventListener("GUIDE_DREAM_CHOOSE_SELECT",onGameEventCase);
               break;
            case 28:
               Global.g_LocalEvents.removeEventListener("GUIDE_DREAM_CHOOSE_SELECT2",onGameEventCase);
               break;
            case 29:
               Global.g_LocalEvents.removeEventListener("GUIDE_CHOOSE_SOUL_BUTTON",onGameEventCase);
               break;
            case 1001:
               m_arrows.removeEventListener("click",onEventCase);
               Global.g_LocalEvents.removeEventListener("Click_Orbment_Panel",onGameEventCase);
               break;
            case 2001:
               Global.g_LocalEvents.removeEventListener("OPEN_ADVENTURE_MAP",onGameEventCase);
               break;
            case 2011:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OPEN_SKILL_PANEL",onGameEventCase);
               break;
            case 2012:
               Global.g_Stage.removeEventListener("click",onEventCase);
               break;
            case 3001:
               Global.g_Stage.removeEventListener("click",onEventCase);
               break;
            case 4001:
            case 5001:
            case 6001:
               Global.g_LocalEvents.removeEventListener("Click_Orbment_Panel",onGameEventCase);
         }
         m_listener = 0;
      }
      
      private function onCase1(param1:KeyboardEvent) : void
      {
         this.removeListener();
         this.onComplete();
      }
      
      private function onGameEventCase(param1:GameEvent) : void
      {
         this.removeListener();
         if(this.m_specialArr[true])
         {
            NewGuideControl.getInstance().jumpTo(int(this.m_specialArr[true]));
         }
         else
         {
            this.onComplete();
         }
      }
      
      private function onEventCase(param1:Event) : void
      {
         if(param1 is MouseEvent)
         {
            (param1 as MouseEvent).stopPropagation();
         }
         this.removeListener();
         this.onComplete();
      }
      
      private function onUpdateNPCPanelCase(param1:GameEvent) : void
      {
      }
      
      private function onFinishTaskCase(param1:GameEvent) : void
      {
      }
      
      private function onOpenNPCPanelCase(param1:GameEvent) : void
      {
      }
      
      private function onDeadInPass(param1:GameEvent) : void
      {
         Send.requestReliveInGuide();
         AlivePanelControl.getInstance().closeSos();
         var _loc3_:String = "我帮你恢复了战斗力。快起来继续战斗吧！<p></p>使用<font color=\'#ff0000\'>W、S、A、D</font>进行移动，<font color=\'#ff0000\'>J、K</font>分别是攻击和跳跃。";
         var _loc4_:String = "注意躲避对方的技能哦。";
         var _loc2_:OneGuideData = NewGuideDataControl.getInstance().getGuideData(10);
         NewGuideControl.getInstance().showPassTalk(this.m_data.speakerName,_loc3_,_loc4_,this.m_data.headPic,this.m_data.headX,this.m_data.headY,5000);
      }
      
      private function onComplete() : void
      {
         this.clear();
         this.dispatchEvent(new Event("complete"));
      }
   }
}

