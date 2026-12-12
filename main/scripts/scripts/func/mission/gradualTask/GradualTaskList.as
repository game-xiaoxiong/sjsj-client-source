package func.mission.gradualTask
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mission.DataMissionControl;
   import func.mission.MissionData;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class GradualTaskList extends F_window
   {
      
      private const ITEM_NUM:int = 5;
      
      private var m_items:Vector.<GradualTaskItem>;
      
      private var m_txtPageNum:F_label;
      
      private var m_btnPageUp:F_button;
      
      private var m_btnPageDown:F_button;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_taskArr:Array;
      
      public function GradualTaskList()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_TaskList_Gradual_Mc") as MovieClip;
         m_items = new Vector.<GradualTaskItem>();
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            m_items.push(new GradualTaskItem(m_mainView["fla_mcItem" + _loc2_] as MovieClip));
            _loc2_++;
         }
         var _loc1_:MovieClip = m_mainView["fla_mcPage"] as MovieClip;
         m_txtPageNum = new F_label(_loc1_["fla_txtPageNum"] as TextField);
         m_btnPageUp = new F_button(_loc1_["fla_btnPageUp"] as SimpleButton);
         m_btnPageDown = new F_button(_loc1_["fla_btnPageDown"] as SimpleButton);
         super.createChildren();
         this.addInit();
         this.setTaskData(m_taskArr);
      }
      
      override public function show() : void
      {
         super.show();
         this.addInit();
         this.refreshPage();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeInit();
      }
      
      private function addInit() : void
      {
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
      }
      
      private function removeInit() : void
      {
         m_btnPageUp.removeEventListener("click",onPageUp);
         m_btnPageDown.removeEventListener("click",onPageDown);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      private function refreshPage() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:MissionData = null;
         m_txtPageNum.text = m_curPage + "/" + m_maxPage;
         if(m_taskArr)
         {
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               _loc2_ = (m_curPage - 1) * 5 + _loc3_;
               if(m_taskArr[_loc2_])
               {
                  _loc1_ = DataMissionControl.getInstance().getMissionData(int(m_taskArr[_loc2_]));
                  m_items[_loc3_].data = _loc1_;
               }
               else
               {
                  m_items[_loc3_].data = null;
               }
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               m_items[_loc3_].data = null;
               _loc3_++;
            }
         }
      }
      
      public function setTaskData(param1:Array) : void
      {
         m_taskArr = param1;
         if(m_taskArr)
         {
            m_maxPage = (m_taskArr.length + 5 - 1) / 5;
            if(m_maxPage == 0)
            {
               m_maxPage = 1;
            }
            if(m_curPage > m_maxPage)
            {
               m_curPage = m_maxPage;
            }
         }
         else
         {
            m_curPage = 1;
            m_maxPage = 1;
         }
         if(this.m_loadCompleted && Boolean(this.isPopUp))
         {
            this.refreshPage();
         }
      }
   }
}

