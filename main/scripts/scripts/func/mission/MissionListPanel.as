package func.mission
{
   import cfg.Global;
   import cfg.staticCFG;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.PopUpControl;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class MissionListPanel extends UIComponent
   {
      
      public const TASK_COUNT:int = 5;
      
      private var m_content:MovieClip;
      
      private var m_mcTaskVec:Vector.<MissionTaskItem>;
      
      private var m_mcTaskBackGround:MovieClip;
      
      private var m_startLen:Number;
      
      private var m_offset:Number;
      
      private var m_btnHide:F_button;
      
      private var m_btnShow:F_button;
      
      private var m_mcTaskBg:MovieClip;
      
      private var m_bgOrigionX:Number;
      
      public function MissionListPanel()
      {
         super();
         this.initName();
         this.layer = 9;
         this.isSideBar = true;
         this.closeByEsc = false;
         this.addChild(this.m_content);
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         if(GameData.g_isClassicMode)
         {
            m_content = Global.g_ResourcesManager.getResForDisObj("Fla_TaskList_Mc") as MovieClip;
         }
         else
         {
            m_content = Global.g_ResourcesManager.getResForDisObj("Fla_NewTaskList_Mc") as MovieClip;
         }
         m_btnHide = new F_button(m_content["fla_btnHide"] as SimpleButton);
         m_btnShow = new F_button(m_content["fla_btnShow"] as SimpleButton);
         m_mcTaskBg = m_content["fla_mcTaskBg"];
         m_mcTaskBackGround = m_content["fla_mcTaskBackGround"] as MovieClip;
         m_mcTaskVec = new Vector.<MissionTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_mcTaskVec.push(new MissionTaskItem(_loc1_,m_content["fla_mcTask" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_offset = m_content["fla_mcTask2"].y - m_content["fla_mcTask1"].y;
         m_startLen = m_mcTaskBackGround.height - m_offset * 5;
         m_mcTaskBackGround.visible = GameData.g_isClassicMode;
         m_bgOrigionX = m_mcTaskBackGround.x;
         m_btnHide.addEventListener("click",onHide);
         m_btnShow.addEventListener("click",onShow);
      }
      
      public function onHide(param1:MouseEvent) : void
      {
         MissionModule.getInstance().openOrCloseTaskList(false);
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         MissionModule.getInstance().openOrCloseTaskList(true);
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Boolean = false;
         if(staticCFG.currentFightArea != 0)
         {
            this.hide();
            return;
         }
         if(!this.isPopUp)
         {
            this.show();
         }
         var _loc2_:int = MissionModule.getInstance().stateData.getTaskCount();
         if(_loc2_ == 0)
         {
            this.m_mcTaskBackGround.visible = false;
         }
         else
         {
            if(GameData.g_isClassicMode)
            {
               this.m_mcTaskBackGround.visible = true;
            }
            this.m_mcTaskBackGround.height = m_startLen + m_offset * _loc2_;
         }
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            this.m_mcTaskVec[_loc3_].resetData();
            _loc3_++;
         }
         if(_loc2_ == 0)
         {
            this.m_btnHide.visible = false;
            this.m_btnShow.visible = false;
            if(this.m_mcTaskBg)
            {
               this.m_mcTaskBg.visible = false;
            }
         }
         else
         {
            _loc1_ = MissionModule.getInstance().stateData.taskListVisible;
            this.m_btnHide.visible = _loc1_;
            this.m_btnShow.visible = !_loc1_;
            if(this.m_mcTaskBg)
            {
               this.m_mcTaskBg.visible = _loc1_;
            }
            if(!_loc1_)
            {
               this.m_mcTaskBackGround.x = m_bgOrigionX + 80;
            }
            else
            {
               this.m_mcTaskBackGround.x = m_bgOrigionX;
            }
         }
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      public function topPopUp() : void
      {
         PopUpControl.switchWindowToTop(this);
      }
   }
}

