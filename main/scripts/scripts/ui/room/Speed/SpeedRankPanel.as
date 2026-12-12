package ui.room.Speed
{
   import cfg.Global;
   import cfg.constCFG;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class SpeedRankPanel extends F_window
   {
      
      private var m_btnPrePage:F_button;
      
      private var m_btnNextPage:F_button;
      
      private var m_textCurPage:F_label;
      
      private var m_mcRankTitle:MovieClip;
      
      private var m_mcHistoryTitle:MovieClip;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 4;
      
      private var m_teamInfo:Vector.<SpeedRankTeamItem>;
      
      public function SpeedRankPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["SpeedOtherRes"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         addAllListener();
      }
      
      override public function hide() : void
      {
         removeAllListener();
         super.hide();
         this.m_curPage = 1;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SpeedRankTeamItem = null;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_SpeedRank_Mc") as MovieClip;
         m_mcRankTitle = m_mainView["fla_mcRankTitle"] as MovieClip;
         m_mcRankTitle.mouseEnabled = false;
         m_mcRankTitle.mouseChildren = false;
         m_mcHistoryTitle = m_mainView["fla_mcHistoryTitle"] as MovieClip;
         m_mcHistoryTitle.mouseEnabled = false;
         m_mcHistoryTitle.mouseChildren = false;
         m_mcHistoryTitle.visible = false;
         m_btnPrePage = new F_button(m_mainView["fla_btnPrePage"] as SimpleButton);
         m_btnNextPage = new F_button(m_mainView["fla_btnNextPage"] as SimpleButton);
         m_textCurPage = new F_label(m_mainView["fla_textPageNum"] as TextField);
         addAllListener();
         m_teamInfo = new Vector.<SpeedRankTeamItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = new SpeedRankTeamItem(m_mainView["fla_mcRankItem" + _loc1_],_loc1_);
            m_teamInfo.push(_loc2_);
            _loc1_++;
         }
         refresh();
         super.createChildren();
      }
      
      private function addAllListener() : void
      {
         m_btnPrePage.addEventListener("click",onClickPageUp);
         m_btnNextPage.addEventListener("click",onClickPageDown);
      }
      
      private function removeAllListener() : void
      {
         m_btnPrePage.removeEventListener("click",onClickPageUp);
         m_btnNextPage.removeEventListener("click",onClickPageDown);
      }
      
      private function onClickPageUp(param1:MouseEvent) : void
      {
         m_curPage = m_curPage - 1;
         if(m_curPage < 1)
         {
            m_curPage = 1;
         }
         refresh();
      }
      
      private function onClickPageDown(param1:MouseEvent) : void
      {
         m_curPage = m_curPage + 1;
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         refresh();
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Boolean = false;
         var _loc1_:int = 0;
         if(this.m_loadCompleted)
         {
            _loc5_ = false;
            _loc1_ = RoomControl.getInstance().stateData.roomType;
            if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc1_) > 0)
            {
               _loc5_ = true;
            }
            if(SpeedRankControl.getInstance().showType == 0)
            {
               m_btnPrePage.visible = true;
               m_btnNextPage.visible = true;
               m_textCurPage.visible = true;
               m_mcRankTitle.visible = true;
               m_mcHistoryTitle.visible = false;
               m_maxPage = 4;
               if(m_curPage < 1)
               {
                  m_curPage = 0;
               }
               if(m_curPage > m_maxPage)
               {
                  m_curPage = m_maxPage;
               }
               m_textCurPage.text = m_curPage + "/" + m_maxPage;
               _loc3_ = SpeedRankDataControl.getInstance().length;
               _loc2_ = 0;
               while(_loc2_ < 5)
               {
                  _loc4_ = (m_curPage - 1) * 5 + _loc2_;
                  if(_loc5_)
                  {
                     m_teamInfo[_loc2_].setData(_loc4_ + 1,SpeedRankDataControl.getInstance().getTopsSpeedDataByIndex(_loc4_,_loc1_));
                  }
                  else
                  {
                     m_teamInfo[_loc2_].setData(_loc4_ + 1,SpeedRankDataControl.getInstance().getDataByIndex(_loc4_));
                  }
                  _loc2_++;
               }
            }
            else
            {
               m_btnPrePage.visible = false;
               m_btnNextPage.visible = false;
               m_textCurPage.visible = false;
               if(_loc5_)
               {
                  m_mcRankTitle.visible = true;
                  m_mcHistoryTitle.visible = false;
               }
               else
               {
                  m_mcRankTitle.visible = false;
                  m_mcHistoryTitle.visible = true;
               }
               if(_loc5_)
               {
                  _loc3_ = SpeedRankDataControl.getInstance().getTopsSpeedHistoryNum(_loc1_) + 1;
               }
               else
               {
                  _loc3_ = SpeedRankDataControl.getInstance().historyNum;
               }
               m_maxPage = (_loc3_ + 4) / 5;
               if(m_curPage < 1)
               {
                  m_curPage = 0;
               }
               if(m_curPage > m_maxPage)
               {
                  m_curPage = m_maxPage;
               }
               m_textCurPage.text = m_curPage + "/" + m_maxPage;
               _loc2_ = 0;
               while(_loc2_ < 5)
               {
                  _loc4_ = -((m_curPage - 1) * 5 + _loc2_ + 1);
                  if(_loc5_)
                  {
                     m_teamInfo[_loc2_].setData(_loc4_,SpeedRankDataControl.getInstance().getTopsSpeedHistoryDataByIndex(-_loc4_,_loc1_));
                  }
                  else
                  {
                     m_teamInfo[_loc2_].setData(_loc4_,SpeedRankDataControl.getInstance().getHistoryDataByIndex(-_loc4_));
                  }
                  _loc2_++;
               }
            }
         }
      }
   }
}

