package ui.story
{
   import cfg.Global;
   import cfg.GlobalResource;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitNewGuideAll;
   import control.load.ResetBitmap;
   import data.*;
   import event.GameEvent;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import ui.PopUpControl;
   import ui.setting.value.GameSetMemoryData;
   import ui.story.animation.GuideNextTween;
   import ui.story.animation.GuideTextField;
   
   public class StoryPanel extends Sprite
   {
      
      private var m_speaker:TextField;
      
      private var m_headPic:ResetBitmap;
      
      private var m_storyText:GuideTextField;
      
      private var m_isNext:Boolean;
      
      private var m_nextBtn:GuideNextTween;
      
      private var m_allLimitBuff:BuffLimitNewGuideAll;
      
      private var m_endText:StoryEndText;
      
      private var m_xml:XML;
      
      private var m_panelInfo:XML;
      
      private var m_timer:Timer;
      
      public function StoryPanel(param1:XML)
      {
         super();
         trace("打开StoryPanel:",param1.@panelId);
         this.m_xml = param1;
         init();
         if(param1.@initBuff > 0)
         {
            initBuff();
         }
      }
      
      private function init() : void
      {
         if(int(m_xml.@delayTime) != 0)
         {
            m_timer = new Timer(int(m_xml.@delayTime),1);
            m_timer.addEventListener("timerComplete",onTimerCompleteShowPanel);
            m_timer.start();
            trace("StoryPanel[",m_xml.@panelId,"]设置计时器");
         }
         else
         {
            showPanel();
         }
      }
      
      private function onTimerCompleteShowPanel(param1:TimerEvent) : void
      {
         m_timer.removeEventListener("timerComplete",onTimerCompleteShowPanel);
         m_timer.stop();
         showPanel();
         m_timer = null;
      }
      
      public function showPanel() : void
      {
         if(!m_xml)
         {
            trace("StoryPanel中xml为空！！");
            return;
         }
         if(int(this.m_xml.@infoId) == 0)
         {
            initMask();
            initParent();
            return;
         }
         m_panelInfo = StoryDataControl.getInstance().getPanelInfo(int(this.m_xml.@infoId));
         if(!m_panelInfo)
         {
            trace("StoryPanel中没有找到PanelInfo[",int(this.m_xml.@infoId),"]");
            return;
         }
         trace("StoryPanel[",m_xml.@panelId,"]打开了panel");
         m_isNext = m_xml.@isNext > 0;
         initMask();
         initUI();
         initText();
         initParent();
      }
      
      private function initMask() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(int(this.m_xml.@isNext) > 0 || String(this.m_xml.@endText) != "")
         {
            _loc1_ = int(m_xml.@panelX);
            _loc2_ = int(m_xml.@panelY);
            this.graphics.beginFill(0,0.1);
            this.graphics.drawRect(-1 * _loc1_,-1 * _loc2_,1000,560);
            this.graphics.endFill();
            PopUpControl.hideMask();
         }
      }
      
      private function initBuff() : void
      {
         m_allLimitBuff = new BuffLimitNewGuideAll(GameData.me);
         BuffControl.getInstance().addClientBuff(m_allLimitBuff,GameData.g_id);
      }
      
      private function initParent() : void
      {
         x = m_xml.@panelX;
         y = m_xml.@panelY;
         Global.g_SceneManager.addChildToScene(this,9);
      }
      
      private function initUI() : void
      {
         addChild(getBmpBg(150));
         if(String(m_panelInfo.@headPic).length > 1)
         {
            if(String(m_panelInfo.@headPic) == "myself")
            {
               if(GameData.me.sex == 1)
               {
                  m_headPic = new ResetBitmap("scene_touxiang_npc_nanzhujue");
               }
               else
               {
                  m_headPic = new ResetBitmap("scene_touxiang_npc_nvzhujue");
               }
            }
            else
            {
               m_headPic = new ResetBitmap(m_panelInfo.@headPic);
            }
            if(m_headPic)
            {
               m_headPic.x = m_panelInfo.@headPicX;
               m_headPic.y = m_panelInfo.@headPicY;
               if(String(m_panelInfo.@headPic) == "myself" && GameData.me.sex == 0)
               {
                  m_headPic.y += 23;
               }
               if(int(m_panelInfo.@headPicSide) == 1)
               {
                  m_headPic.scaleX = -1;
               }
               addChild(m_headPic);
            }
         }
      }
      
      private function initText() : void
      {
         if(m_panelInfo.@speaker == "")
         {
            m_speaker = getSpeaker("神秘人",uint(m_panelInfo.@color));
         }
         else if(m_panelInfo.@speaker == "myself")
         {
            m_speaker = getSpeaker(GameData.me.name,uint(m_panelInfo.@color));
         }
         else
         {
            m_speaker = getSpeaker(m_panelInfo.@speaker,uint(m_panelInfo.@color));
         }
         m_speaker.mouseEnabled = false;
         m_speaker.width = 150;
         m_speaker.height = 30;
         addChild(m_speaker);
         m_storyText = new GuideTextField();
         m_storyText.setDeftTextFormat(16777215,16);
         m_storyText.setKeyTextFormat(m_xml.@keyColor);
         m_storyText.width = 320;
         m_storyText.height = 100;
         var _loc1_:String = String(m_xml.@text).replace(/PLAYERNAME/g,GameData.me.name);
         m_storyText.addText(_loc1_,m_xml.@keys);
         addChild(m_storyText);
         if(int(m_panelInfo.@textX) != 0)
         {
            m_speaker.x = m_panelInfo.@textX;
            m_storyText.x = m_panelInfo.@textX;
         }
         else
         {
            m_speaker.x = 170;
            m_storyText.x = 170;
         }
         if(int(m_panelInfo.@textY) != 0)
         {
            m_speaker.y = m_panelInfo.@textY;
            m_storyText.y = int(m_panelInfo.@textY) + 25;
         }
         else
         {
            m_speaker.y = 8;
            m_storyText.y = 33;
         }
         m_storyText.addEventListener("complete",onTextOver);
      }
      
      private function onTextOver(param1:Event) : void
      {
         var _loc2_:Timer = null;
         this.dispatchEvent(new Event("TEXTOVER"));
         if(m_isNext)
         {
            m_nextBtn = new GuideNextTween();
            m_nextBtn.x = m_storyText.x + 310 - m_nextBtn.width;
            m_nextBtn.y = 110;
            addChild(m_nextBtn);
            this.addEventListener("click",onNextStepClick);
            Global.g_Stage.addEventListener("keyDown",onNextStepKeyDown);
         }
         else if(String(m_xml.@endText).length != 0)
         {
            m_endText = new StoryEndText(m_xml.@endText);
            this.m_endText.x = m_storyText.x + 310 - this.m_endText.width;
            this.m_endText.y = 140 - this.m_endText.height;
            this.addChild(m_endText);
            m_endText.buttonMode = true;
            m_endText.addEventListener("click",this.onEndText);
         }
         else if(int(m_xml.@lastTime) == 0)
         {
            this.textEndAndRemoveBuff();
         }
         else if(int(m_xml.@lastTime) > 0)
         {
            _loc2_ = new Timer(int(m_xml.@lastTime),1);
            _loc2_.addEventListener("timerComplete",this.onTimerComplete);
            _loc2_.start();
         }
         else if(m_allLimitBuff && int(this.m_xml.@buffLast) == 0)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,m_allLimitBuff.id);
            this.m_allLimitBuff = null;
         }
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.target as Timer;
         _loc2_.stop();
         _loc2_.removeEventListener("timerComplete",this.onTimerComplete);
         this.textEndAndRemoveBuff();
      }
      
      private function onNextStepClick(param1:MouseEvent) : void
      {
         this.removeEventListener("click",onNextStepClick);
         Global.g_Stage.removeEventListener("keyDown",onNextStepKeyDown);
         if(!m_isNext && m_nextBtn)
         {
            m_nextBtn.destroy();
         }
         this.textEndAndRemoveBuff();
      }
      
      private function onNextStepKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == GameSetMemoryData.s_attack_keyCode)
         {
            this.removeEventListener("click",onNextStepClick);
            Global.g_Stage.removeEventListener("keyDown",onNextStepKeyDown);
            if(!m_isNext && m_nextBtn)
            {
               m_nextBtn.destroy();
            }
            this.textEndAndRemoveBuff();
         }
      }
      
      private function onEndText(param1:MouseEvent) : void
      {
         m_endText.removeEventListener("click",this.onEndText);
         this.textEndAndRemoveBuff();
      }
      
      private function textEndAndRemoveBuff() : void
      {
         if(m_allLimitBuff && int(this.m_xml.@buffLast) == 0)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,m_allLimitBuff.id);
            this.m_allLimitBuff = null;
         }
         this.dispatchEvent(new GameEvent("STORY_TEXT_END"));
      }
      
      private function getBmpBg(param1:Number) : DisplayObject
      {
         var _loc2_:DisplayObject = null;
         _loc2_ = GlobalResource.getDisplayObject(GlobalResource.NPC_BG);
         _loc2_.height = param1;
         _loc2_.width = 500;
         return _loc2_;
      }
      
      private function getSpeaker(param1:String, param2:uint) : TextField
      {
         var _loc3_:GlowFilter = new GlowFilter();
         _loc3_.color = 0;
         _loc3_.alpha = 1;
         _loc3_.blurX = 2;
         _loc3_.blurY = 2;
         _loc3_.strength = 2;
         _loc3_.quality = 2;
         var _loc4_:TextField = new TextField();
         _loc4_.defaultTextFormat = new TextFormat(null,15,param2,true,false,false,null,null,"center");
         _loc4_.text = param1;
         _loc4_.autoSize = "left";
         _loc4_.filters = [_loc3_];
         _loc4_.selectable = false;
         return _loc4_;
      }
      
      public function closePanel() : void
      {
         if(m_timer)
         {
            m_timer.removeEventListener("timerComplete",onTimerCompleteShowPanel);
            m_timer.stop();
            m_timer = null;
         }
         if(m_allLimitBuff)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,m_allLimitBuff.id);
            this.m_allLimitBuff = null;
         }
         if(parent)
         {
            parent.removeChild(this);
         }
         while(numChildren)
         {
            removeChildAt(0);
         }
         if(m_storyText)
         {
            m_storyText.destroy();
         }
         if(m_nextBtn)
         {
            m_nextBtn.destroy();
         }
         m_allLimitBuff = null;
         m_nextBtn = null;
         m_headPic = null;
         m_storyText = null;
         m_speaker = null;
         this.m_endText = null;
         this.m_xml = null;
         Global.g_Stage.focus = null;
         PopUpControl.showMask();
      }
   }
}

