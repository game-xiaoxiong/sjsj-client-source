package func.hell.hellDoor.ui
{
   import cfg.Global;
   import control.TimeManage;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.hell.hellDoor.HellDoorControl;
   import ui.commonComponent.CommonMouseZoom;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import wx.core.UIComponent;
   
   public class SwordSubUI extends CommonSubUI
   {
      
      private static const STAR_NUM:int = 3;
      
      private static const STAR_POS_ARR:Array = [{
         "x":47.75,
         "y":-9.25
      },{
         "x":-9.25,
         "y":30.75
      },{
         "x":11.75,
         "y":99.75
      },{
         "x":69.75,
         "y":105.75
      },{
         "x":90.75,
         "y":100.75
      },{
         "x":280.75,
         "y":110.75
      },{
         "x":260.75,
         "y":120.75
      },{
         "x":180.75,
         "y":70.75
      },{
         "x":140.75,
         "y":50.75
      },{
         "x":112.75,
         "y":24.75
      },{
         "x":72.75,
         "y":58.75
      }];
      
      private var m_swordProgress:MovieClip;
      
      private var m_shineVec:Vector.<MovieClip>;
      
      private var m_tempArr:Array;
      
      private var m_mouseZoom:CommonMouseZoom;
      
      private var m_mcMouseCursor:MovieClip;
      
      private var m_isStart:Boolean = false;
      
      private var m_txtProgress:F_label;
      
      private var m_starVec:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var m_clickCount:int = 0;
      
      private var m_countStarEnd:int = 0;
      
      private var m_desProgress:int = 1;
      
      public function SwordSubUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_swordProgress = m_content["fla_mcSwordProgress"];
         m_mcMouseCursor = Global.g_ResourcesManager.getResForDisObj("HellDoor_Chuizi_Mc") as MovieClip;
         m_swordProgress.gotoAndStop(1);
         m_content.addEventListener("mouseDown",onChuiziDown);
         m_content.addEventListener("mouseUp",onChuiziUp);
         m_mouseZoom = new CommonMouseZoom(m_content,m_mcMouseCursor,false);
         m_mcMouseCursor.gotoAndStop(1);
         m_txtProgress = new F_label(m_content["fla_txtProgress"]);
         m_txtProgress.bold = true;
         m_mouseZoom.showCursor(true);
         m_content.addEventListener("click",onContentClick);
      }
      
      private function onContentClick(param1:MouseEvent) : void
      {
         if(m_isStart == false)
         {
            (m_parentPanel as HellDoorSwordPanel).onStartClick();
         }
      }
      
      private function onChuiziUp(param1:MouseEvent) : void
      {
         m_mcMouseCursor.gotoAndStop(1);
      }
      
      private function onChuiziDown(param1:MouseEvent) : void
      {
         m_mcMouseCursor.gotoAndStop(2);
      }
      
      public function startRestoreGame() : void
      {
         var _loc1_:int = 0;
         m_isStart = true;
         m_tempArr = STAR_POS_ARR.concat();
         m_clickCount = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_starVec.push(addStar());
            _loc1_++;
         }
         TimeManage.getInstance().add(200,playStar);
      }
      
      private function playStar() : void
      {
         var _loc1_:MovieClip = null;
         if(m_starVec.length > 0)
         {
            _loc1_ = m_starVec.pop();
            _loc1_.addEventListener("enterFrame",onStarPlaying);
            _loc1_.addEventListener("click",onStarClick);
            _loc1_.gotoAndPlay(1);
         }
         else
         {
            TimeManage.getInstance().remove(playStar);
         }
      }
      
      private function onStarClick(param1:MouseEvent) : void
      {
         m_clickCount = m_clickCount + 1;
         PromptControl.getInstance().autoDestroyText("中了！第" + m_clickCount + "次");
         (param1.currentTarget as MovieClip).removeEventListener("click",onStarClick);
      }
      
      private function onStarPlaying(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.removeEventListener("enterFrame",onStarPlaying);
            _loc2_.removeEventListener("click",onStarClick);
            if(_loc2_.parent)
            {
               _loc2_.parent.removeChild(_loc2_);
            }
            m_countStarEnd = m_countStarEnd + 1;
            if(m_countStarEnd >= 3)
            {
               m_isStart = false;
               m_countStarEnd = 0;
               HellDoorControl.getInstance().requestConsumeGhost(-1,m_clickCount >= 3);
            }
         }
      }
      
      public function updateSwordProgress(param1:int, param2:int) : void
      {
         var _loc3_:int = m_swordProgress.totalFrames * param1 / param2;
         m_desProgress = _loc3_;
         m_swordProgress.addEventListener("enterFrame",onSwordProgressFrame);
         m_swordProgress.gotoAndPlay(m_swordProgress.currentFrame);
         var _loc4_:int = Math.floor(param1 / param2 * 100);
         m_txtProgress.text = _loc4_ + "%";
      }
      
      private function onSwordProgressFrame(param1:Event) : void
      {
         if(m_swordProgress.currentFrame >= m_desProgress)
         {
            m_swordProgress.removeEventListener("enterFrame",onSwordProgressFrame);
            m_swordProgress.gotoAndStop(m_swordProgress.currentFrame);
         }
      }
      
      private function playProgress() : void
      {
      }
      
      private function addStar() : MovieClip
      {
         var _loc1_:int = CommonUtils.getRandomInRange(0,m_tempArr.length - 1);
         var _loc3_:Point = new Point(m_tempArr[_loc1_].x,m_tempArr[_loc1_].y);
         m_tempArr.splice(_loc1_,1);
         var _loc2_:MovieClip = Global.g_ResourcesManager.getResForDisObj("HellDoor_Star_Mc") as MovieClip;
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         _loc2_.gotoAndStop(1);
         m_content.addChild(_loc2_);
         return _loc2_;
      }
   }
}

