package func.lanternsFestival.ui
{
   import cfg.Global;
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.lantern.FestiveLanternControl;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import func.riddleGame.RiddleGameControl;
   import func.yuanxiao.YuanXiaoControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   
   public class CityPointUI
   {
      
      private var m_content:MovieClip;
      
      private var m_mcName:String;
      
      private var m_subPointVec:Vector.<SimpleButton> = new Vector.<SimpleButton>();
      
      private var m_actFactor:int = -1;
      
      private var m_clickTime:int = 0;
      
      private var m_secreteArr:Array = ["点击一百次有惊喜，你当前已点击1次","点击一百次有惊喜，你当前已点击2次","点击一百次有惊喜，你当前已点击3次","你真的相信点击100次会有惊喜？","再次提醒你，今天不是愚人节","你已经点了6次了，再坚持94次","欢乐的时间过得特别快","既然你如此坚持，你一定想听些不一样的吧","点击一百次有惊喜，你当前已点击9次","点击一百次有惊喜，你当前已点击10次","点击一百次有惊喜，你当前已点击11次","你还在？","那我就告诉你，关于这个世界的真相"];
      
      private var m_sTheta:Number = 270;
      
      private var m_sR:Number = 50;
      
      private var m_sScale:Number = 0;
      
      private var m_ox:int = 50;
      
      private var m_oy:int = 50;
      
      private var m_stepScale:Number = 0.02;
      
      private var m_stepCount:Number = 0;
      
      private var m_stepTheta:Number = 4;
      
      private var m_stepR:Number = 0.6;
      
      private var m_gap:int = 12;
      
      private var m_stepTime:int = 20;
      
      public function CityPointUI(param1:MovieClip, param2:String)
      {
         var _loc4_:int = 0;
         var _loc3_:SimpleButton = null;
         super();
         m_content = param1;
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_mcName = param2;
         if(m_mcName == "fla_mcSecrete")
         {
            m_content.buttonMode = true;
            m_content.addEventListener("click",onSecrete);
         }
         resetParams();
         _loc4_ = 4;
         while(_loc4_ >= 1)
         {
            _loc3_ = m_content["fla_btn" + _loc4_] as SimpleButton;
            if(_loc3_)
            {
               if(_loc4_ == 1)
               {
                  LanternsCityExchangeControl.getInstance().taskBtnVec.push(_loc3_);
               }
               _loc3_.visible = false;
               m_subPointVec.push(_loc3_);
               _loc3_.addEventListener("click",onSubMouseClick);
            }
            _loc4_--;
         }
      }
      
      public function updateTaskBtn() : void
      {
      }
      
      protected function onSecrete(param1:MouseEvent) : void
      {
         RiddleGameControl.getInstance().openRiddleGamePanel();
      }
      
      public function get actFactor() : int
      {
         return m_actFactor;
      }
      
      public function set actFactor(param1:int) : void
      {
         m_actFactor = param1;
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         startHideSubBtn();
      }
      
      private function startHideSubBtn() : void
      {
         if(m_actFactor == -1)
         {
            return;
         }
         m_actFactor = -1;
         TimeManage.getInstance().add(m_stepTime,rotate);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         startShowSubBtn();
      }
      
      private function startShowSubBtn() : void
      {
         if(m_actFactor == 1)
         {
            return;
         }
         m_actFactor = 1;
         TimeManage.getInstance().add(m_stepTime,rotate);
      }
      
      protected function onSubMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         afterClick(m_mcName,m_subPointVec.indexOf(_loc2_) + 1);
      }
      
      private function afterClick(param1:String, param2:int) : void
      {
         Global.g_LocalEvents.addEventListener("STORY_OVER",onStoryOver);
         switch(param1 + param2.toString())
         {
            case "fla_mcTavern1":
               AdventureMapContorl.getInstance().openToPass(198202);
               PromptControl.getInstance().debugText("剿鬼副本");
               break;
            case "fla_mcTavern2":
               if(LanternsCityExchangeControl.getInstance().getMissionStatus(3) == 1)
               {
                  PromptControl.getInstance().autoDestroyText("请先完成右侧任务");
               }
               else
               {
                  NewStoryModule.getInstance().startStory(500058);
               }
               break;
            case "fla_mcRiceBall1":
               YuanXiaoControl.getInstance().openGamePanel();
               PromptControl.getInstance().autoDestroyText("快到碗里来~");
               break;
            case "fla_mcRiceBall2":
               if(LanternsCityExchangeControl.getInstance().getMissionStatus(2) == 1)
               {
                  PromptControl.getInstance().autoDestroyText("请先完成右侧任务");
               }
               else
               {
                  NewStoryModule.getInstance().startStory(500056);
               }
               break;
            case "fla_mcChallenge1":
               RoomControl.getInstance().open1V1Room();
               break;
            case "fla_mcChallenge2":
               if(LanternsCityExchangeControl.getInstance().getMissionStatus(4) == 1)
               {
                  PromptControl.getInstance().autoDestroyText("请先完成右侧任务");
               }
               else
               {
                  NewStoryModule.getInstance().startStory(500060);
               }
               break;
            case "fla_mcLanternsRiddle1":
               FestiveLanternControl.getInstance().openPanelRiver();
               PromptControl.getInstance().debugText("猜灯谜");
               break;
            case "fla_mcLanternsRiddle2":
               FestiveLanternControl.getInstance().openPanelRiver();
               PromptControl.getInstance().debugText("放花灯");
               break;
            case "fla_mcLanternsRiddle3":
               FestiveLanternControl.getInstance().openPanelRiver();
               PromptControl.getInstance().debugText("做花灯");
               break;
            case "fla_mcLanternsRiddle4":
               if(LanternsCityExchangeControl.getInstance().getMissionStatus(1) == 1)
               {
                  PromptControl.getInstance().autoDestroyText("请先完成右侧任务");
               }
               else
               {
                  NewStoryModule.getInstance().startStory(500054);
               }
         }
      }
      
      protected function onStoryOver(param1:NewStoryEvent) : void
      {
         var _loc4_:String = "";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"任务提示",4);
         _loc3_.yesLabel = "现在就去";
         _loc3_.noLabel = "取消";
         var _loc2_:int = int(param1.Parameter);
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onStoryOver);
         if(LanternsCityExchangeControl.getInstance().getMissionStatus((_loc2_ - 500054) / 2 + 1) == 3)
         {
            PromptControl.getInstance().autoDestroyText("你已经完成当前任务");
            return;
         }
         switch(_loc2_ - 500054)
         {
            case 0:
               _loc3_.content = "请放1个花灯";
               _loc3_.yesCallBack = huadeng;
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 2:
               _loc3_.content = "玩1次接元宵";
               _loc3_.yesCallBack = yuanxiao;
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 4:
               _loc3_.content = "通关【酒馆】副本";
               _loc3_.yesCallBack = jiuguan;
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 6:
               _loc3_.content = "去【校场】PK一场";
               _loc3_.yesCallBack = leitai;
               PromptWindowControl.getInstance().prompt(_loc3_);
         }
      }
      
      private function leitai() : void
      {
         afterClick("fla_mcChallenge",1);
      }
      
      private function jiuguan() : void
      {
         afterClick("fla_mcTavern",1);
      }
      
      private function yuanxiao() : void
      {
         afterClick("fla_mcRiceBall",1);
      }
      
      private function huadeng() : void
      {
         afterClick("fla_mcLanternsRiddle",2);
      }
      
      private function resetParams() : void
      {
         switch(m_mcName)
         {
            case "fla_mcTavern":
               m_ox = 110;
               m_oy = 66;
               break;
            case "fla_mcChallenge":
               m_ox = 80;
               m_oy = 46;
               m_sR = 50;
               m_stepR = 0;
               m_stepTheta = 6;
               break;
            case "fla_mcRiceBall":
               m_ox = 40;
               m_oy = 29;
               break;
            case "fla_mcLanternsRiddle":
               m_ox = 50;
               m_oy = 30;
               m_stepTheta = 6;
         }
      }
      
      private function rotate() : void
      {
         var _loc4_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc6_:int = 0;
         var _loc2_:SimpleButton = null;
         var _loc3_:Number = NaN;
         var _loc1_:Number = 0;
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < m_subPointVec.length)
         {
            _loc2_ = m_subPointVec[_loc6_] as SimpleButton;
            _loc1_ = m_stepCount - _loc6_ * m_gap;
            if(_loc1_ < 0)
            {
               _loc2_.visible = false;
               _loc1_ = 0;
            }
            else
            {
               _loc2_.visible = true;
            }
            if(m_actFactor == 1 && m_sScale + m_stepScale * _loc1_ >= 1)
            {
               TimeManage.getInstance().remove(rotate);
               m_stepCount -= m_actFactor * 2.5;
               return;
            }
            if(m_actFactor == -1 && m_sScale + m_stepScale * _loc1_ <= 0)
            {
               _loc2_.visible = false;
               if(++_loc5_ >= m_subPointVec.length)
               {
                  TimeManage.getInstance().remove(rotate);
                  m_stepCount = 0;
                  return;
               }
            }
            else
            {
               _loc4_ = m_sR + _loc1_ * m_stepR;
               _loc7_ = m_sTheta - _loc1_ * m_stepTheta;
               _loc8_ = _loc7_ * 3.141592653589793 / 180;
               _loc10_ = _loc4_ * Math.sin(_loc8_) + m_ox;
               _loc9_ = _loc4_ * Math.cos(_loc8_) + m_oy;
               _loc3_ = 1 / (1 / m_stepScale - _loc6_ * m_gap);
               _loc2_.scaleX = m_sScale + _loc3_ * _loc1_;
               _loc2_.scaleY = m_sScale + _loc3_ * _loc1_;
               _loc2_.x = _loc10_;
               _loc2_.y = _loc9_;
            }
            _loc6_++;
         }
         m_stepCount += m_actFactor * 2.5;
      }
   }
}

