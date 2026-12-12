package ui.newGuide
{
   import cfg.Global;
   import control.map.astar.FindPathControl;
   import data.GameData;
   import data.MonsterData;
   import data.baseData.RolePosData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import ui.mainUI.MainUIContorl;
   import ui.newGuide.panel.GuideBattleAnimation;
   import ui.newGuide.panel.GuideSoulSelectView;
   import ui.newGuide.panel.GuideTalkingDialog;
   import ui.newGuide.panel.NewGuideTip;
   
   public class OneGuide extends EventDispatcher
   {
      
      private var m_data:OneGuideData;
      
      private var m_listener:int;
      
      private var m_dialogPanel:GuideTalkingDialog;
      
      private var m_dialogPanelRight:GuideTalkingDialog;
      
      private var m_soulSelectPanel:GuideSoulSelectView;
      
      private var m_battleAnimation:GuideBattleAnimation;
      
      private var m_guideTip:NewGuideTip;
      
      private var m_guideMc:int = 0;
      
      private var m_guideMcListener:int = 0;
      
      private var m_guideMcParam:int = 0;
      
      private var m_mask:Sprite;
      
      public function OneGuide(param1:OneGuideData = null)
      {
         super();
         this.resetData(param1);
      }
      
      public function getGuideData() : OneGuideData
      {
         return this.m_data;
      }
      
      public function resetData(param1:OneGuideData) : void
      {
         trace("设置guide data：" + (param1 == null ? "空" : param1.index));
         this.m_data = param1;
         this.clear();
         if(!this.m_data)
         {
            return;
         }
         switch(this.m_data.type - 1)
         {
            case 0:
               this.openDialogPanel();
               break;
            case 1:
               if(GameData.g_isClassicMode)
               {
                  this.openGuideTip();
               }
               else
               {
                  switch(this.m_data.tipType - 1)
                  {
                     case 0:
                        autoWalk(2000075);
                        break;
                     case 6:
                        autoWalk(2000074);
                        break;
                     default:
                        this.openGuideTip();
                  }
               }
               break;
            case 2:
               this.openBattleAnimation();
               break;
            case 3:
               this.openSoulSelectPanel();
               break;
            case 4:
               this.showGuideMc();
               break;
            default:
               this.onOneGuideComplete(null);
         }
      }
      
      private function autoWalk(param1:int) : void
      {
         var _loc2_:RolePosData = null;
         var _loc3_:MonsterData = GameData.g_monsterList.getMonsterByType(param1);
         if(_loc3_)
         {
            _loc2_ = new RolePosData();
            _loc2_.x = _loc3_.x;
            _loc2_.y = _loc3_.y;
            GameData.me.desPos = _loc2_;
            m_mask = new Sprite();
            m_mask.graphics.beginFill(0,0.5);
            m_mask.graphics.drawRect(0,0,1000,560);
            m_mask.graphics.endFill();
            MainUIContorl.getInstance().mainUIView.addGuideMask(m_mask);
            NewGuideControl.getInstance().autoWalk = true;
            GameData.me.findPath = FindPathControl.getInstance().findPath(_loc3_.x,_loc3_.y);
         }
      }
      
      public function continueGuide() : void
      {
         if(this.m_mask && this.m_mask.parent)
         {
            this.m_mask.parent.removeChild(this.m_mask);
            this.m_mask = null;
         }
         this.openGuideTip();
      }
      
      public function clear() : void
      {
         this.clearEventListener();
         if(this.m_dialogPanel)
         {
            this.m_dialogPanel.clear();
            this.m_dialogPanel.hide();
         }
         if(this.m_dialogPanelRight)
         {
            this.m_dialogPanelRight.clear();
            this.m_dialogPanelRight.hide();
         }
         if(this.m_soulSelectPanel)
         {
            this.m_soulSelectPanel.hide();
            this.m_soulSelectPanel.destroy();
            this.m_soulSelectPanel = null;
         }
         if(this.m_battleAnimation)
         {
            this.m_battleAnimation.hide();
            this.m_battleAnimation.destroy();
            this.m_battleAnimation = null;
         }
         if(this.m_guideTip)
         {
            this.m_guideTip.hide();
         }
         if(m_guideMc > 0)
         {
            this.clearGuideMc();
         }
      }
      
      private function clearEventListener() : void
      {
         if(this.m_dialogPanel)
         {
            this.m_dialogPanel.removeEventListener("complete",onOneGuideComplete);
         }
         if(this.m_dialogPanelRight)
         {
            this.m_dialogPanelRight.removeEventListener("complete",onOneGuideComplete);
         }
         if(this.m_soulSelectPanel)
         {
            this.m_soulSelectPanel.removeEventListener("complete",onOneGuideComplete);
         }
         if(this.m_guideTip)
         {
            trace("清除监听GuideTip完成");
            this.m_guideTip.removeEventListener("complete",onOneGuideComplete);
         }
         if(this.m_battleAnimation)
         {
            this.m_battleAnimation.removeEventListener("complete",onOneGuideComplete);
         }
      }
      
      private function openBattleAnimation() : void
      {
         if(!this.m_battleAnimation)
         {
            this.m_battleAnimation = new GuideBattleAnimation();
         }
         m_battleAnimation.addEventListener("complete",onOneGuideComplete);
         m_battleAnimation.show();
      }
      
      private function openDialogPanel() : void
      {
         var _loc1_:MovieClip = null;
         if(this.m_data.headDir == 1)
         {
            if(!this.m_dialogPanel)
            {
               _loc1_ = Global.g_ResourcesManager.getResForDisObj("Fla_GuideTalkingDialog") as MovieClip;
               this.m_dialogPanel = new GuideTalkingDialog(_loc1_);
            }
            this.m_dialogPanel.resetData(this.m_data);
            this.m_dialogPanel.addEventListener("complete",onOneGuideComplete);
            this.m_dialogPanel.show();
         }
         else
         {
            if(!this.m_dialogPanelRight)
            {
               _loc1_ = Global.g_ResourcesManager.getResForDisObj("Fla_GuideTalkingDialog_Right") as MovieClip;
               this.m_dialogPanelRight = new GuideTalkingDialog(_loc1_);
            }
            this.m_dialogPanelRight.addEventListener("complete",onOneGuideComplete);
            this.m_dialogPanelRight.resetData(this.m_data);
            this.m_dialogPanelRight.show();
         }
      }
      
      private function openGuideTip() : void
      {
         if(!this.m_guideTip)
         {
            this.m_guideTip = new NewGuideTip();
         }
         trace("注册监听GuideTip完成");
         this.m_guideTip.addEventListener("complete",onOneGuideComplete);
         this.m_guideTip.resetData(this.m_data);
         this.m_guideTip.show();
      }
      
      private function openSoulSelectPanel() : void
      {
         if(!this.m_soulSelectPanel)
         {
            this.m_soulSelectPanel = new GuideSoulSelectView();
         }
         this.m_soulSelectPanel.addEventListener("complete",onOneGuideComplete);
         this.m_soulSelectPanel.show();
      }
      
      private function onOneGuideComplete(param1:Event) : void
      {
         Global.g_NetEvents.dispatchEvent(new GameEvent("GUIDE_SEND_STEP",[this.m_data.mark,this.m_data.index]));
         this.dispatchEvent(new Event("complete"));
      }
      
      private function showGuideMc() : void
      {
         var _loc2_:int = this.m_data.mcId;
         var _loc1_:int = this.m_data.showType;
         GuideMcControl.getInstance().setMcState(_loc2_,true,_loc1_);
         m_guideMc = _loc2_;
         m_guideMcListener = this.m_data.tipType;
         m_guideMcParam = int(this.m_data.speakerName);
         switch(m_guideMcListener - 1)
         {
            case 0:
               Global.g_LocalEvents.addEventListener("GUIDE_MISSION_COMPLETE",onMissionComplete);
               break;
            case 1:
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_SKILL_PANEL",onGameEvent);
         }
         Global.g_LocalEvents.addEventListener("GUIDE_MC_CLOSE",onGameEvent);
      }
      
      private function clearGuideMc() : void
      {
         GuideMcControl.getInstance().setMcState(m_guideMc,false,1);
         switch(m_guideMcListener - 1)
         {
            case 0:
               Global.g_LocalEvents.removeEventListener("GUIDE_MISSION_COMPLETE",onMissionComplete);
               break;
            case 1:
               Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OPEN_SKILL_PANEL",onGameEvent);
         }
         Global.g_LocalEvents.removeEventListener("GUIDE_MC_CLOSE",onGameEvent);
         m_guideMc = 0;
         m_guideMcParam = 0;
         m_guideMcListener = 0;
      }
      
      private function onMissionComplete(param1:GameEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == m_guideMcParam)
         {
            this.onOneGuideComplete(null);
         }
      }
      
      private function onGameEvent(param1:GameEvent) : void
      {
         this.onOneGuideComplete(null);
      }
   }
}

