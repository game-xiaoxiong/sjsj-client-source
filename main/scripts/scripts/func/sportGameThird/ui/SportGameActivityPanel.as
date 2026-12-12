package func.sportGameThird.ui
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.room.RoomControl;
   import data.versionData.Version;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.vip.DisplayObjectWithScrollBar;
   import uiComponent.button.F_button;
   import uiComponent.scrollBar.F_scrollBar;
   import uiComponent.text.F_textInput;
   import utils.DateManage;
   
   public class SportGameActivityPanel extends CommonWindow
   {
      
      private var m_itemVec:Vector.<SportGameActivityItem>;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_mcDescContent:MovieClip;
      
      private var m_link:DisplayObjectWithScrollBar;
      
      private var m_inputTxt:F_textInput;
      
      private var m_btnStart:F_button;
      
      private var m_inputMc:MovieClip;
      
      private var curDay:int = 0;
      
      public function SportGameActivityPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function get itemVec() : Vector.<SportGameActivityItem>
      {
         return m_itemVec;
      }
      
      private function startBtnOnClick(param1:MouseEvent) : void
      {
         if(m_inputTxt.text != "")
         {
            this.hide();
            if(int(m_inputTxt.text) == 820001)
            {
               RoomControl.getInstance().requestAccessToOnePass(int(m_inputTxt.text));
            }
            else
            {
               AdventureMapContorl.getInstance().openToPass(int(m_inputTxt.text));
            }
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_inputMc = m_mainView["fla_mcInput"];
         m_btnStart = new F_button(m_mainView["fla_mcInput"]["fla_btnStart"] as SimpleButton);
         m_inputMc.visible = false;
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer || Version.getVersionName() == "?v=null")
         {
            m_btnStart.addEventListener("click",this.startBtnOnClick);
            m_inputMc.visible = true;
         }
         m_inputTxt = new F_textInput(m_mainView["fla_mcInput"]["fla_InputId"]);
         m_scrollBar = new F_scrollBar(m_mainView["fla_mcContent"]["fla_mcScrollBar"],"vertical",Global.g_Stage);
         m_scrollBar.pageSize = 440;
         m_mcDescContent = m_mainView["fla_mcContent"]["fla_mcContent"];
         m_link = new DisplayObjectWithScrollBar(m_mcDescContent,m_scrollBar);
         var _loc1_:Date = DateManage.getInstance().getCheckedNowTime();
         curDay = _loc1_.dateUTC;
         this.reInitItemVec();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameActivity";
         mainViewClass = "SportGameActivity_MainView_Mc";
         exclusiveType = 2;
         hasMask = false;
      }
      
      public function reInitItemVec() : void
      {
         var _loc1_:int = 0;
         m_itemVec = new Vector.<SportGameActivityItem>();
         SportGameActivityConfigData.getInstance().initConfig();
         var _loc2_:Array = SportGameActivityConfigData.getInstance().getActivityDic();
         _loc1_ = 1;
         while(_loc1_ <= 16)
         {
            if(_loc1_ <= _loc2_.length)
            {
               m_itemVec.push(new SportGameActivityItem(m_mainView["fla_mcContent"]["fla_mcContent"]["fla_mcActivityItem" + _loc1_],this,_loc1_,_loc2_[_loc1_ - 1]));
            }
            else
            {
               (m_mainView["fla_mcContent"]["fla_mcContent"]["fla_mcActivityItem" + _loc1_] as DisplayObjectContainer).visible = false;
            }
            _loc1_++;
         }
         m_link.scrollHight = _loc2_.length * 68 + 160;
         m_link.setEdge(10,true);
         m_link.resetCrollBar();
         m_link.toEdge();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         var _loc1_:int = 0;
         super.updateWhenHide();
         _loc1_ = 0;
         while(_loc1_ < m_itemVec.length)
         {
            m_itemVec[_loc1_].abs_removeInit();
            _loc1_++;
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Date = DateManage.getInstance().getCheckedNowTime();
         if(_loc1_.dateUTC != curDay)
         {
            curDay = _loc1_.dateUTC;
            this.reInitItemVec();
         }
         super.updateWhenShow();
         AdventureMapContorl.showBg = true;
         _loc2_ = 0;
         while(_loc2_ < m_itemVec.length)
         {
            m_itemVec[_loc2_].abs_addInit();
            _loc2_++;
         }
      }
      
      public function extendItem(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_itemVec.length)
         {
            m_itemVec[_loc2_].hideExtend();
            _loc2_++;
         }
         m_itemVec[param1 - 1].showExtend();
         _loc3_ = 0;
         while(_loc3_ < m_itemVec.length)
         {
            m_itemVec[_loc3_].resetPosition();
            _loc3_++;
         }
      }
   }
}

