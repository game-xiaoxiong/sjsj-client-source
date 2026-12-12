package ui.worldBoss
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.worldBoss.WorldBossControl;
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import render.role.Player4Story;
   import ui.topButton.TopButtonControl;
   import uiComponent.text.F_label;
   import wx.utils.StringUtil;
   
   public class WorldBossItem extends EventDispatcher implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_isAppear:Boolean;
      
      private var m_stopTime:int;
      
      private var m_moveCount:int;
      
      private var m_mcGhost:MovieClip;
      
      private var m_txtTalk:F_label;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_showTalkTime:int;
      
      private var m_mcBossBlood:MovieClip;
      
      private var m_textBloodNum:F_label;
      
      private var m_mcCountDown:MovieClip;
      
      private var m_textLastTime:F_label;
      
      private var m_player4Story:Player4Story;
      
      private var m_playerData:PlayerData;
      
      private var m_tomb:WorldBossTomb;
      
      public function WorldBossItem(param1:MovieClip, param2:MovieClip)
      {
         super();
         this.m_content = param1;
         m_tomb = new WorldBossTomb(param2);
         m_mcGhost = this.m_content["fla_mcWorldBoss"] as MovieClip;
         m_txtTalk = new F_label(this.m_content["fla_txtTalk"]);
         m_mcBackGround = this.m_content["fla_mcBackGround"] as MovieClip;
         m_mcBossBlood = m_content["fla_mcBossBlood"] as MovieClip;
         m_mcBossBlood.stop();
         m_textBloodNum = new F_label(m_content["fla_textBloodNum"] as TextField);
         m_mcCountDown = m_content["fla_mcCountDown"] as MovieClip;
         m_textLastTime = new F_label(m_content["fla_mcCountDown"]["fla_textLastTime"] as TextField);
         this.m_content.buttonMode = true;
         this.m_content.mouseChildren = false;
         this.m_content.addEventListener("click",onMouseClick);
         this.m_content.addEventListener("mouseOver",onMouseOver);
         this.m_content.addEventListener("mouseOut",onMouseOut);
         m_content.stop();
         onMakePlayer(10071,100);
         m_mcGhost.addChild(m_player4Story);
         addRender();
         this.hideTalk();
      }
      
      public function addRender() : void
      {
         if(m_player4Story)
         {
            RenderControl.getInstance().addItem(m_player4Story);
         }
      }
      
      public function removeRender() : void
      {
         if(m_player4Story)
         {
            RenderControl.getInstance().removeItem(m_player4Story);
         }
      }
      
      private function onMakePlayer(param1:int, param2:int) : void
      {
         m_playerData = new PlayerData();
         m_playerData.h = 0;
         m_playerData.x = 0;
         m_playerData.y = 0;
         m_playerData.panelDir = 1;
         m_playerData.name = "";
         m_playerData.actID = 1;
         m_playerData.soulID = param1;
         m_playerData.classID = m_playerData.soulID;
         m_playerData.level = param2;
         m_playerData.HP = 99999;
         m_playerData.maxHP = 99999;
         m_player4Story = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_playerData.x = 20;
         m_player4Story.reset(m_playerData);
         m_player4Story.showName = false;
      }
      
      private function showTalk() : void
      {
         this.m_txtTalk.visible = true;
         this.m_mcBackGround.visible = true;
      }
      
      private function hideTalk() : void
      {
         this.m_txtTalk.visible = false;
         this.m_txtTalk.text = "我要大闹一番";
         this.m_mcBackGround.visible = false;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(GameData.me.level < 10)
         {
            this.m_txtTalk.text = "练到十级再过来";
            return;
         }
         this.dispatchEvent(new Event("MOUSE_CLICK"));
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_mcGhost.filters = [new GlowFilter(16776960)];
         var _loc2_:int = Math.random() * 4;
         this.showTalk();
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_mcGhost.filters = null;
         this.hideTalk();
      }
      
      public function appear() : void
      {
         addRender();
         this.m_content.visible = true;
         this.m_tomb.visible = false;
         TweenControl.getInstance().addTween(this);
      }
      
      public function setHP(param1:int) : void
      {
         m_textBloodNum.text = param1 + "/" + 5204399;
         var _loc2_:int = param1 * 100 / 5204399;
         if(_loc2_ < 1)
         {
            _loc2_ = 1;
         }
         else if(_loc2_ > 100)
         {
            _loc2_ = 100;
         }
         m_mcBossBlood.gotoAndStop(_loc2_);
      }
      
      public function hide() : void
      {
         removeRender();
         this.m_content.visible = false;
         this.m_tomb.visible = false;
         TweenControl.getInstance().removeTween(this);
         if(!GameData.g_isClassicMode)
         {
            TopButtonControl.getInstance().removeDynamicButton(77);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         if(staticCFG.currentFightArea != 0)
         {
            return;
         }
         var _loc3_:int = WorldBossControl.getInstance().enterLastTime;
         if(_loc3_ > 0)
         {
            this.m_mcCountDown.visible = true;
            _loc2_ = _loc3_;
            this.m_textLastTime.text = "" + StringUtil.formToTimeString(_loc2_,"小时","分","秒",2);
         }
         else
         {
            this.m_mcCountDown.visible = false;
         }
      }
      
      public function destroy() : void
      {
         this.hide();
      }
   }
}

