package ui.achieve.base
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.WindowNotClose;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_textTimer;
   import utils.DisplayTool;
   
   public class AchieveInfo extends WindowNotClose
   {
      
      private var m_panel:MovieClip;
      
      private var m_list:Array;
      
      private var m_num:int;
      
      private var m_close:F_button;
      
      private var m_movie:MovieClip;
      
      private var m_ok:F_button;
      
      private var m_grid0:F_absGrid;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_grid3:F_absGrid;
      
      private var m_grid4:F_absGrid;
      
      private var m_grid5:F_absGrid;
      
      private var m_grid6:F_absGrid;
      
      private var m_grid7:F_absGrid;
      
      private var m_grid8:F_absGrid;
      
      private var m_grid9:F_absGrid;
      
      private var m_grids:Array;
      
      private var m_timer:F_textTimer;
      
      private var m_callback:Function;
      
      private var m_time:int;
      
      public function AchieveInfo()
      {
         super();
      }
      
      public function openInit(param1:Array, param2:Function = null, param3:* = 9) : void
      {
         m_callback = param2;
         m_list = param1;
         m_time = param3;
         m_grids = [];
         initUI();
         initListerner();
      }
      
      private function initUI() : void
      {
         switch(int(m_list.length) - 1)
         {
            case 0:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm1") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grids.push(m_grid0);
               break;
            case 1:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm2") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grids.push(m_grid0,m_grid1);
               break;
            case 2:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm3") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grid2 = new F_absGrid(1,m_panel["fla_mcGrid2"]);
               m_grids.push(m_grid0,m_grid1,m_grid2);
               break;
            case 3:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm4") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grid2 = new F_absGrid(1,m_panel["fla_mcGrid2"]);
               m_grid3 = new F_absGrid(1,m_panel["fla_mcGrid3"]);
               m_grids.push(m_grid0,m_grid1,m_grid2,m_grid3);
               break;
            case 4:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm5") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grid2 = new F_absGrid(1,m_panel["fla_mcGrid2"]);
               m_grid3 = new F_absGrid(1,m_panel["fla_mcGrid3"]);
               m_grid4 = new F_absGrid(1,m_panel["fla_mcGrid4"]);
               m_grids.push(m_grid0,m_grid1,m_grid2,m_grid3,m_grid4);
               break;
            case 5:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm6") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grid2 = new F_absGrid(1,m_panel["fla_mcGrid2"]);
               m_grid3 = new F_absGrid(1,m_panel["fla_mcGrid3"]);
               m_grid4 = new F_absGrid(1,m_panel["fla_mcGrid4"]);
               m_grid5 = new F_absGrid(1,m_panel["fla_mcGrid5"]);
               m_grids.push(m_grid0,m_grid1,m_grid2,m_grid3,m_grid4,m_grid5);
               break;
            case 6:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm7") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grid2 = new F_absGrid(1,m_panel["fla_mcGrid2"]);
               m_grid3 = new F_absGrid(1,m_panel["fla_mcGrid3"]);
               m_grid4 = new F_absGrid(1,m_panel["fla_mcGrid4"]);
               m_grid5 = new F_absGrid(1,m_panel["fla_mcGrid5"]);
               m_grid6 = new F_absGrid(1,m_panel["fla_mcGrid6"]);
               m_grids.push(m_grid0,m_grid1,m_grid2,m_grid3,m_grid4,m_grid5,m_grid6);
               break;
            case 7:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm8") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grid2 = new F_absGrid(1,m_panel["fla_mcGrid2"]);
               m_grid3 = new F_absGrid(1,m_panel["fla_mcGrid3"]);
               m_grid4 = new F_absGrid(1,m_panel["fla_mcGrid4"]);
               m_grid5 = new F_absGrid(1,m_panel["fla_mcGrid5"]);
               m_grid6 = new F_absGrid(1,m_panel["fla_mcGrid6"]);
               m_grid7 = new F_absGrid(1,m_panel["fla_mcGrid7"]);
               m_grids.push(m_grid0,m_grid1,m_grid2,m_grid3,m_grid4,m_grid5,m_grid6,m_grid7);
               break;
            case 8:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm9") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grid2 = new F_absGrid(1,m_panel["fla_mcGrid2"]);
               m_grid3 = new F_absGrid(1,m_panel["fla_mcGrid3"]);
               m_grid4 = new F_absGrid(1,m_panel["fla_mcGrid4"]);
               m_grid5 = new F_absGrid(1,m_panel["fla_mcGrid5"]);
               m_grid6 = new F_absGrid(1,m_panel["fla_mcGrid6"]);
               m_grid7 = new F_absGrid(1,m_panel["fla_mcGrid7"]);
               m_grid8 = new F_absGrid(1,m_panel["fla_mcGrid8"]);
               m_grids.push(m_grid0,m_grid1,m_grid2,m_grid3,m_grid4,m_grid5,m_grid6,m_grid7,m_grid8);
               break;
            case 9:
               m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_achProm10") as MovieClip;
               m_grid0 = new F_absGrid(1,m_panel["fla_mcGrid0"]);
               m_grid1 = new F_absGrid(1,m_panel["fla_mcGrid1"]);
               m_grid2 = new F_absGrid(1,m_panel["fla_mcGrid2"]);
               m_grid3 = new F_absGrid(1,m_panel["fla_mcGrid3"]);
               m_grid4 = new F_absGrid(1,m_panel["fla_mcGrid4"]);
               m_grid5 = new F_absGrid(1,m_panel["fla_mcGrid5"]);
               m_grid6 = new F_absGrid(1,m_panel["fla_mcGrid6"]);
               m_grid7 = new F_absGrid(1,m_panel["fla_mcGrid7"]);
               m_grid8 = new F_absGrid(1,m_panel["fla_mcGrid8"]);
               m_grid9 = new F_absGrid(1,m_panel["fla_mcGrid9"]);
               m_grids.push(m_grid0,m_grid1,m_grid2,m_grid3,m_grid4,m_grid5,m_grid6,m_grid7,m_grid8,m_grid9);
         }
         m_close = new F_button(m_panel["fla_btnClose"]);
         m_movie = m_panel["fla_mcArrow"] as MovieClip;
         m_ok = new F_button(m_panel["fla_btnOk"]);
         m_timer = new F_textTimer(m_panel["fla_textCnt"]);
         m_timer.start(m_time);
         updateIcons();
         addElement(m_panel);
      }
      
      private function updateIcons() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         _loc1_ = 0;
         while(_loc1_ < m_list.length)
         {
            _loc2_ = m_list[_loc1_];
            m_grids[_loc1_].addOrUpdateIcon(_loc2_);
            _loc1_++;
         }
      }
      
      private function initListerner() : void
      {
         m_ok.addDisObjectEventListener("click",onCloseBtnClick);
         m_close.addDisObjectEventListener("click",onCloseBtnClick);
         m_timer.addEventListener("complete",onClose);
      }
      
      private function removeListerner() : void
      {
         m_ok.removeDisObjectEventListener("click",onCloseBtnClick);
         m_close.removeDisObjectEventListener("click",onCloseBtnClick);
         m_timer.removeEventListener("complete",onClose);
      }
      
      private function onClose(param1:Event) : void
      {
         this.hide();
         if(m_callback != null)
         {
            m_callback();
         }
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         this.hide();
         if(m_callback != null)
         {
            m_callback();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
         DisplayTool.stopMovieClip(m_panel);
         removeElement(m_panel);
         m_panel = null;
      }
   }
}

