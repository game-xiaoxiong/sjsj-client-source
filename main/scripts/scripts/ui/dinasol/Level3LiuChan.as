package ui.dinasol
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class Level3LiuChan extends F_window
   {
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnEnter:SimpleButton;
      
      private var m_mcGet:MovieClip;
      
      private var m_vecMovies:Vector.<MovieClip>;
      
      public function Level3LiuChan(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["WomanUI"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateBtn();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("WomanUI_main") as MovieClip;
         this.initName();
         super.createChildren();
         updateBtn();
      }
      
      private function initName() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:int = 0;
         m_btnGet = m_mainView["fla_btnGet"];
         m_btnGet.addEventListener("click",onBtnClick);
         m_btnEnter = m_mainView["fla_btnEnterCity"];
         m_btnEnter.addEventListener("click",onOpenPK);
         var _loc3_:F_absGrid = new F_absGrid(1,m_mainView["fla_mcGrid"]);
         _loc2_ = GameData.g_propList.getProp(12132);
         _loc3_.addOrUpdateIcon(_loc2_);
         m_mcGet = m_mainView["fla_mcGetItemOver"];
         m_vecMovies = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_vecMovies.push(m_mainView["fla_mcMovie" + _loc1_]);
            _loc1_++;
         }
         m_vecMovies[0].addFrameScript(m_vecMovies[0].totalFrames - 1,onEnd);
      }
      
      private function onEnd() : void
      {
         if(m_vecMovies)
         {
            m_vecMovies[0].visible = false;
            m_vecMovies[0].stop();
         }
      }
      
      private function updateBtn() : void
      {
         m_mcGet.visible = false;
         m_btnEnter.visible = false;
         m_btnGet.visible = true;
         if(m_vecMovies)
         {
            for each(var _loc1_:MovieClip in m_vecMovies)
            {
               _loc1_.visible = false;
               _loc1_.stop();
            }
         }
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         m_mcGet.visible = true;
         m_btnEnter.visible = true;
         m_btnGet.visible = false;
         if(m_vecMovies)
         {
            for each(var _loc2_:MovieClip in m_vecMovies)
            {
               _loc2_.visible = true;
               _loc2_.gotoAndPlay(1);
            }
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         updateBtn();
      }
      
      private function onOpenPK(param1:MouseEvent) : void
      {
         this.hide();
         if(RoomControl.getInstance().open1V1Room())
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.PK]));
         }
      }
   }
}

