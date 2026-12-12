package ui.evaluate
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.base.BitmapNumber;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class TeamEvaluatePanel extends UIComponent implements ITween
   {
      
      private static const EVALUATE_PASSTIME:int = 0;
      
      private static const EVALUATE_HURTCOUNT:int = 1;
      
      private static const EVALUATE_DOUBLEHIT:int = 2;
      
      private static const RESOURCE_ARR:Array = ["fla_mcHurtCount","fla_mcPassTime","fla_mcDoubleHit"];
      
      private static const PLAYER_ARR:Array = ["fla_mcPlayerItem1","fla_mcPlayerItem2","fla_mcPlayerItem3"];
      
      private static const ITEM_NAME_ARR1:Array = ["Fla_TeamEvaluate_HurtCount_png","Fla_TeamEvaluate_PassTime_png","Fla_TeamEvaluate_DoubleHit_Png"];
      
      private static const ITEM_NAME_ARR2:Array = ["Fla_TeamEvaluate_HurtCount_png1","Fla_TeamEvaluate_PassTime_png1","Fla_TeamEvaluate_DoubleHit_Png1"];
      
      private var m_content:MovieClip;
      
      private var m_oneItemEvaluateVec:Vector.<TeamEvaluateItem>;
      
      private var m_playerEvaluateVec:Vector.<TeamEvaluatePlayerItem>;
      
      private var m_mcTotalEvaluate:MovieClip;
      
      private var m_mcTotalEvaluateHolder:MovieClip;
      
      private var m_timeCount:int;
      
      private var m_countBitmap:BitmapNumber;
      
      private var m_isShowTotalEvaluate:Boolean;
      
      private var m_mcBackGround:MovieClip;
      
      private var nameList:Array;
      
      private var m_clickCount:int = 0;
      
      private var m_offsetTime:int = 0;
      
      public function TeamEvaluatePanel()
      {
         super();
         this.initName();
         this.addChild(this.m_content);
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_oneItemEvaluateVec = new Vector.<TeamEvaluateItem>();
         m_playerEvaluateVec = new Vector.<TeamEvaluatePlayerItem>();
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_TeamEvaluatePanel_mc") as MovieClip;
         m_mcTotalEvaluate = m_content["fla_mcTotalEvaluate"] as MovieClip;
         m_mcTotalEvaluateHolder = m_content["fla_mcTotalEvaluate"]["fla_mcTotalEvaluateHolder"] as MovieClip;
         m_mcBackGround = m_content["fla_mcBackGround"] as MovieClip;
         m_mcBackGround.gotoAndStop(1);
         m_countBitmap = new BitmapNumber("fla_number",35);
         m_countBitmap.length = 1;
         SWFUtils.replaceDisplayObject(m_content["fla_mcNumber"],m_countBitmap);
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_oneItemEvaluateVec.push(new TeamEvaluateItem(m_content[RESOURCE_ARR[_loc1_]] as MovieClip,ITEM_NAME_ARR2[_loc1_],_loc1_));
            m_playerEvaluateVec.push(new TeamEvaluatePlayerItem(m_content[PLAYER_ARR[_loc1_]] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_content.addEventListener("click",clickToQuickEnd);
      }
      
      public function play() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:AdventureData = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
         if(_loc1_ && _loc1_.ilimitBeast != 0)
         {
            _loc2_ = 6;
         }
         switch(_loc2_ - 6)
         {
            case 0:
               nameList = ITEM_NAME_ARR2;
               m_mcBackGround.gotoAndStop(2);
               break;
            default:
               nameList = ITEM_NAME_ARR1;
               m_mcBackGround.gotoAndStop(1);
         }
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_oneItemEvaluateVec[_loc3_].nameStr = nameList[_loc3_];
            _loc3_++;
         }
         this.clear();
         TweenControl.getInstance().addTween(this);
      }
      
      private function clickToQuickEnd(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_clickCount = m_clickCount + 1;
         _loc2_ = 0;
         while(_loc2_ < TeamEvaluateControl.TIME_ARR.length)
         {
            _loc3_ = 0;
            _loc4_ = 0;
            while(_loc4_ < _loc2_ + 1)
            {
               _loc3_ += TeamEvaluateControl.TIME_ARR[_loc4_];
               _loc4_++;
            }
            if(m_timeCount < _loc3_)
            {
               m_timeCount = _loc3_;
               break;
            }
            _loc2_++;
         }
      }
      
      public function clear() : void
      {
         var _loc1_:int = 0;
         this.m_clickCount = 0;
         this.m_timeCount = 0;
         m_countBitmap.visible = false;
         this.m_mcTotalEvaluate.visible = false;
         this.m_isShowTotalEvaluate = false;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_oneItemEvaluateVec[_loc1_].reset();
            m_playerEvaluateVec[_loc1_].reset();
            _loc1_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         this.m_timeCount += param1;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_oneItemEvaluateVec[_loc2_].refresh(this.m_timeCount);
            if(this.m_timeCount > TeamEvaluateControl.TIME_ARR[0] + TeamEvaluateControl.TIME_ARR[1])
            {
               m_playerEvaluateVec[_loc2_].refresh(this.m_timeCount - TeamEvaluateControl.TIME_ARR[0] - TeamEvaluateControl.TIME_ARR[1]);
            }
            _loc2_++;
         }
         if(this.m_timeCount > TeamEvaluateControl.TIME_ARR[0])
         {
            this.showTotalEvaluate();
         }
         if(this.m_timeCount > TeamEvaluateControl.TIME_ARR[0] + TeamEvaluateControl.TIME_ARR[1] + TeamEvaluateControl.TIME_ARR[2])
         {
            m_countBitmap.visible = true;
            m_countBitmap.number = (TeamEvaluateControl.TIME_ARR[0] + TeamEvaluateControl.TIME_ARR[1] + TeamEvaluateControl.TIME_ARR[2] + TeamEvaluateControl.TIME_ARR[3] - this.m_timeCount) / 1000;
         }
         if(this.m_timeCount > TeamEvaluateControl.TIME_ARR[0] + TeamEvaluateControl.TIME_ARR[1] + TeamEvaluateControl.TIME_ARR[2] + TeamEvaluateControl.TIME_ARR[3])
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("TEAM_EVALUATE_PANEL_CLOSE"));
            this.hide();
         }
      }
      
      public function refreshPlayerMark() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_playerEvaluateVec[_loc1_].refreshRelationMark();
            _loc1_++;
         }
      }
      
      private function showTotalEvaluate() : void
      {
         if(!this.m_isShowTotalEvaluate)
         {
            this.m_isShowTotalEvaluate = true;
            this.m_mcTotalEvaluate.visible = true;
            this.m_mcTotalEvaluate.gotoAndPlay(1);
            this.m_mcTotalEvaluateHolder.gotoAndPlay(TeamEvaluateControl.SCORE_ARR[TeamEvaluateControl.getInstance().evaluateData.totalEvaluate]);
            if(LoadingConf.g_isMobile)
            {
               this.m_mcTotalEvaluateHolder.stop();
               this.addEventListener("enterFrame",handler);
            }
         }
      }
      
      private function handler(param1:Event) : void
      {
         if(this.m_mcTotalEvaluate.currentFrame == this.m_mcTotalEvaluate.totalFrames)
         {
            this.removeEventListener("enterFrame",handler);
            this.m_mcTotalEvaluate.stop();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.removeEventListener("enterFrame",handler);
         TweenControl.getInstance().removeTween(this);
      }
   }
}

