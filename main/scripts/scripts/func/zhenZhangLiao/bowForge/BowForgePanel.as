package func.zhenZhangLiao.bowForge
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.getTimer;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class BowForgePanel extends CommonWindow
   {
      
      public static const READY:String = "ready";
      
      public static const RUNNING:String = "running";
      
      public static const HAMMERING:String = "hammering";
      
      private var m_button:SimpleButton;
      
      private var m_progress:MovieClip;
      
      private var m_track:MovieClip;
      
      private var m_marker:MovieClip;
      
      private var m_target:MovieClip;
      
      private var m_hammer1:MovieClip;
      
      private var m_hammer2:MovieClip;
      
      private var m_activeHammer:MovieClip;
      
      private var m_txtTime:TextField;
      
      private var m_txtLeftCount:TextField;
      
      private var m_roundHit:Boolean;
      
      private var m_state:String = "ready";
      
      private var m_startTime:int;
      
      private var m_hammerTime:int;
      
      private var m_destroyed:Boolean;
      
      private var m_initialized:Boolean;
      
      private const TRACK_INSET:Number = 3;
      
      private var m_minX:Number;
      
      private var m_maxX:Number;
      
      private var m_speed:Number = 260;
      
      private var m_ifEndCD:Boolean;
      
      private var m_ifCanDuanZaoCount:Boolean;
      
      public function BowForgePanel()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BowForge";
         mainViewClass = "BowForgePanelView";
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 155;
         m_mainView.y = 25;
         if(m_initialized)
         {
            return;
         }
         if(!m_mainView)
         {
            throw new Error("BowForgePanelView 未注册，请使用带 BowForge.as 文档类的最新版 BowForge.swf");
         }
         m_button = m_mainView.getChildByName("fla_btnForge") as SimpleButton;
         if(!m_button)
         {
            throw new ArgumentError("fla_btnForge 必须为 SimpleButton，请更新资源 SWF");
         }
         m_progress = requirePart("fla_mcProgress");
         m_track = requirePart("fla_mcTrack",m_progress);
         m_marker = requirePart("fla_mcMarker",m_progress);
         m_target = requirePart("fla_mcTarget",m_progress);
         m_hammer1 = requirePart("fla_mcHammer1");
         m_hammer2 = requirePart("fla_mcHammer2");
         if(m_hammer1.totalFrames < 2 || m_hammer2.totalFrames < 2)
         {
            throw new ArgumentError("请更新包含 hammer1/hammer2 两段时间轴的 BowForge.swf");
         }
         m_button.useHandCursor = true;
         m_track.mouseEnabled = m_track.mouseChildren = false;
         m_marker.mouseEnabled = m_target.mouseEnabled = m_hammer1.mouseEnabled = m_hammer2.mouseEnabled = false;
         m_marker.mouseChildren = m_target.mouseChildren = m_hammer1.mouseChildren = m_hammer2.mouseChildren = false;
         m_button.addEventListener("click",onStart);
         m_mainView.addEventListener("click",onPanelClick);
         m_mainView.addEventListener("removedFromStage",onRemoved);
         m_initialized = true;
         m_txtTime = m_mainView["fla_txtTime"] as TextField;
         m_txtTime.text = "";
         m_txtLeftCount = m_mainView["fla_txtLeftCount"] as TextField;
         m_txtLeftCount.text = "";
         m_mainView.buttonMode = true;
         m_mainView.useHandCursor = true;
         resetForge();
      }
      
      public function get state() : String
      {
         return m_state;
      }
      
      public function set speed(param1:Number) : void
      {
         if(!isFinite(param1) || param1 <= 0)
         {
            throw new ArgumentError("速度必须为正数");
         }
         if(m_state == "running")
         {
            throw new Error("请在一轮开始前设置速度");
         }
         m_speed = param1;
      }
      
      private function requirePart(param1:String, param2:DisplayObjectContainer = null) : MovieClip
      {
         if(!param2)
         {
            param2 = m_mainView;
         }
         var _loc3_:MovieClip = param2.getChildByName(param1) as MovieClip;
         if(!_loc3_)
         {
            throw new ArgumentError("锻造 FLA 缺少 MovieClip：" + param1);
         }
         return _loc3_;
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(!m_ifCanDuanZaoCount)
         {
            PromptControl.getInstance().autoDestroyText("今日奖励锻造次数已用完");
            return;
         }
         if(!m_ifEndCD)
         {
            PromptControl.getInstance().autoDestroyText("锻造冷却中");
            return;
         }
         param1.stopImmediatePropagation();
         startForge();
      }
      
      public function startForge() : void
      {
         if(m_destroyed || !m_initialized || m_state != "ready")
         {
            return;
         }
         m_state = "running";
         resetHammerView();
         m_button.visible = false;
         updateMoveBounds();
         m_marker.x = m_minX;
         m_startTime = getTimer();
         m_mainView.addEventListener("enterFrame",onFrame);
      }
      
      private function updateMoveBounds() : void
      {
         var _loc2_:Rectangle = m_track.getBounds(m_progress);
         var _loc3_:Rectangle = m_marker.getBounds(m_progress);
         var _loc1_:Number = _loc3_.x - m_marker.x;
         m_minX = _loc2_.left + 3 - _loc1_;
         m_maxX = Math.max(m_minX,_loc2_.right - 3 - _loc3_.width - _loc1_);
      }
      
      private function updateMarker(param1:int) : void
      {
         m_marker.x = BowForgeMotion.markerPosition((param1 - m_startTime) / 1000,m_speed,m_minX,m_maxX);
      }
      
      private function onPanelClick(param1:MouseEvent) : void
      {
         if(m_destroyed || m_state != "running")
         {
            return;
         }
         var _loc2_:Point = m_mainView.globalToLocal(new Point(param1.stageX,param1.stageY));
         if(_loc2_.x < 0 || _loc2_.x > 683 || _loc2_.y < 0 || _loc2_.y > 505)
         {
            return;
         }
         stopForge();
      }
      
      public function stopForge() : void
      {
         if(m_destroyed || !m_initialized || m_state != "running")
         {
            return;
         }
         var _loc3_:int = getTimer();
         updateMarker(_loc3_);
         m_mainView.removeEventListener("enterFrame",onFrame);
         var _loc1_:Rectangle = m_marker.getBounds(m_progress);
         var _loc2_:Rectangle = m_target.getBounds(m_progress);
         var _loc4_:Number = _loc2_.x + _loc2_.width / 2;
         m_roundHit = BowForgeMotion.isHit(_loc1_.x,_loc1_.width,_loc4_);
         m_activeHammer = m_roundHit ? m_hammer2 : m_hammer1;
         m_hammer1.visible = !m_roundHit;
         m_hammer2.visible = m_roundHit;
         m_hammer1.gotoAndStop(1);
         m_hammer2.gotoAndStop(1);
         m_state = "hammering";
         m_hammerTime = _loc3_;
         m_mainView.addEventListener("enterFrame",onFrame);
         if(m_roundHit)
         {
            m_mainView.dispatchEvent(new BowForgeEvent("bowForgeHit",_loc1_.x,_loc4_,true));
         }
         ZhenZhangLiaoSend.requestHitReward(m_roundHit);
      }
      
      private function onFrame(param1:Event) : void
      {
         var _loc3_:int = 0;
         if(m_destroyed)
         {
            return;
         }
         var _loc2_:int = getTimer();
         if(m_state == "running")
         {
            updateMarker(_loc2_);
         }
         else if(m_state == "hammering")
         {
            _loc3_ = (_loc2_ - m_hammerTime) / 1000 * 30;
            showHammerFrame(Math.min(_loc3_,m_activeHammer.totalFrames - 1));
            if(_loc3_ >= m_activeHammer.totalFrames)
            {
               m_mainView.removeEventListener("enterFrame",onFrame);
               m_state = "ready";
               m_button.visible = true;
               m_mainView.dispatchEvent(new BowForgeEvent("bowForgeHammerComplete",m_marker.x,m_target.x + m_target.width / 2,m_roundHit));
            }
         }
      }
      
      private function showHammerFrame(param1:int) : void
      {
         if(m_activeHammer)
         {
            m_activeHammer.gotoAndStop(param1 + 1);
         }
      }
      
      private function resetHammerView() : void
      {
         m_hammer1.gotoAndStop(1);
         m_hammer2.gotoAndStop(1);
         m_hammer1.visible = true;
         m_hammer2.visible = false;
         m_activeHammer = null;
         m_roundHit = false;
      }
      
      public function resetForge() : void
      {
         if(m_destroyed || !m_initialized)
         {
            return;
         }
         m_mainView.removeEventListener("enterFrame",onFrame);
         m_state = "ready";
         m_button.visible = true;
         updateMoveBounds();
         m_marker.x = m_minX;
         m_marker.stop();
         m_target.stop();
         resetHammerView();
      }
      
      private function onRemoved(param1:Event) : void
      {
         if(param1.target == m_mainView)
         {
            resetForge();
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = ZhenZhangLiaoControl.getInstance().m_duanzaoEndTime - _loc2_;
         if(_loc1_ > 0)
         {
            if(m_txtTime != null)
            {
               m_txtTime.text = "等待时间:" + DateManage.getInstance().getChangeTimeFormatMS(_loc1_);
            }
            m_ifEndCD = false;
         }
         else
         {
            if(m_txtTime != null)
            {
               m_txtTime.text = "";
            }
            m_ifEndCD = true;
         }
         if(m_txtLeftCount != null)
         {
            m_txtLeftCount.text = "今日次数:" + (int(3 - ZhenZhangLiaoControl.getInstance().m_duanZaoCount)) + "/3";
         }
         if(ZhenZhangLiaoControl.getInstance().m_duanZaoCount >= 3)
         {
            m_ifCanDuanZaoCount = false;
         }
         else
         {
            m_ifCanDuanZaoCount = true;
         }
         if(m_ifCanDuanZaoCount == false || m_ifEndCD == false)
         {
            m_button.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_button.filters = null;
         }
         if(!m_initialized || m_destroyed)
         {
            return;
         }
         m_button.visible = m_state == "ready";
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         resetForge();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override public function hide() : void
      {
         resetForge();
         super.hide();
      }
      
      override public function destroy() : void
      {
         resetForge();
         super.destroy();
      }
   }
}

