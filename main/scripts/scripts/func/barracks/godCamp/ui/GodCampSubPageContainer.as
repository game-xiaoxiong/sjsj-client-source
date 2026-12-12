package func.barracks.godCamp.ui
{
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import func.barracks.godCamp.godcampBless.GodCampBlessSubPage;
   import func.barracks.godCamp.mentalMethod.GodCampMentalMethodSubPage;
   import func.barracks.godCamp.military.GodCampMilitarySubPage;
   import func.barracks.godCamp.teamPass.GodCampTeamPassSubPage;
   import func.barracks.godCamp.teamRank.CampRankSend;
   import func.barracks.godCamp.ui.offLine.GodCampSubOffLineList;
   import func.barracks.godCamp.ui.subPage.GodCampActivity;
   import func.barracks.godCamp.ui.subPage.GodCampPKRoomList;
   import func.barracks.godCamp.ui.subPage.GodCampSubMemberList;
   import newFunc.auction.AuctionControl;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class GodCampSubPageContainer extends CommonSubUI
   {
      
      public static const PAGE_MEMBER_LIST:int = 1;
      
      public static const PAGE_ACTIVITY_LIST:int = 2;
      
      public static const PAGE_PK_LIST:int = 3;
      
      public static const PAGE_2V2PK_LIST:int = 31;
      
      public static const PAGE_3V3PK_LIST:int = 32;
      
      public static const PAGE_BLESS_LIST:int = 4;
      
      public static const PAGE_MILITARY_SUB:int = 6;
      
      public static const PAGE_MENTALMETHOD_SUB:int = 5;
      
      public static const PAGE_CAMP_AUCTION:int = 7;
      
      public static const PAGE_CAMP_TEAM_PASS:int = 8;
      
      public static const PAGE_OFFLINE_LIST:int = 9;
      
      private var m_pageDic:Dictionary;
      
      private var m_currentShowPage:int = -1;
      
      public function GodCampSubPageContainer(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function checkIsPKList() : Boolean
      {
         return m_currentShowPage == 3 || m_currentShowPage == 31 || m_currentShowPage == 32;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_pageDic = new Dictionary();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      public function getSubPage(param1:int) : CommonSubUI
      {
         var _loc2_:CommonSubUI = null;
         if(m_pageDic[param1] == null)
         {
            if(param1 > 10)
            {
               param1 /= 10;
            }
            switch(param1 - 1)
            {
               case 0:
                  _loc2_ = new GodCampSubMemberList(null,m_parentPanel,0);
                  break;
               case 1:
                  _loc2_ = new GodCampActivity(null,m_parentPanel,0);
                  _loc2_.addEventListener("GODCAMP_ACTIVITY_CLICK",onHandleEvent);
                  break;
               case 2:
                  _loc2_ = new GodCampPKRoomList(null,m_parentPanel);
                  _loc2_.addEventListener("SUBPAGE_CLOSE",onHandleEvent);
                  break;
               case 3:
                  _loc2_ = new GodCampBlessSubPage(null,m_parentPanel,0);
                  _loc2_.addEventListener("SUBPAGE_CLOSE",onHandleEvent);
                  break;
               case 4:
                  _loc2_ = new GodCampMentalMethodSubPage(null,m_parentPanel,0);
                  _loc2_.addEventListener("SUBPAGE_CLOSE",onHandleEvent);
                  break;
               case 5:
                  _loc2_ = new GodCampMilitarySubPage(null,m_parentPanel,0);
                  _loc2_.addEventListener("SUBPAGE_CLOSE",onHandleEvent);
                  break;
               case 7:
                  _loc2_ = new GodCampTeamPassSubPage(null,m_parentPanel,0);
                  _loc2_.addEventListener("SUBPAGE_CLOSE",onHandleEvent);
                  break;
               case 8:
                  _loc2_ = new GodCampSubOffLineList(null,m_parentPanel,0);
                  break;
               default:
                  throw Error("没有这种子页类型  " + param1);
            }
            _loc2_.visible = false;
            m_pageDic[param1] = _loc2_;
         }
         return m_pageDic[param1];
      }
      
      private function onHandleEvent(param1:LocalEvent) : void
      {
         switch(param1.type)
         {
            case "GODCAMP_ACTIVITY_CLICK":
               clickActivity(param1);
               break;
            case "SUBPAGE_CLOSE":
               showSubPage(2);
         }
      }
      
      private function clickActivity(param1:LocalEvent) : void
      {
         switch(param1.Parameter)
         {
            case 1:
               showSubPage(5);
               break;
            case 2:
               showSubPage(6);
               break;
            case 3:
               showSubPage(4);
               break;
            case 4:
               AuctionControl.getInstance().openPanel();
               break;
            case 5:
               CampRankSend.requestAuctionPassData();
               showSubPage(8);
         }
      }
      
      public function updateSubPage(param1:int) : void
      {
         (getSubPage(param1) as CommonSubUI).readyToUpdate();
      }
      
      public function isShowingPage(param1:int) : Boolean
      {
         return m_currentShowPage == param1;
      }
      
      public function showSubPage(param1:int) : void
      {
         var _loc2_:CommonSubUI = null;
         if(m_currentShowPage == param1)
         {
            return;
         }
         if(m_currentShowPage != -1 && getSubPage(m_currentShowPage).content && m_content.contains(getSubPage(m_currentShowPage).content))
         {
            _loc2_ = getSubPage(m_currentShowPage);
            _loc2_.visible = false;
            m_content.removeChild(_loc2_.content);
         }
         getSubPage(param1).addEventListener("complete",onPageComplete);
         getSubPage(param1).startLoad();
         m_currentShowPage = param1;
      }
      
      private function onPageComplete(param1:Event) : void
      {
         var _loc2_:CommonSubUI = param1.currentTarget as CommonSubUI;
         m_content.addChild(_loc2_.content);
         _loc2_.readyToUpdate();
         _loc2_.abs_addInit();
         _loc2_.visible = true;
      }
      
      public function resetPage() : void
      {
         var _loc1_:CommonSubUI = null;
         switch(m_currentShowPage - 3)
         {
            case 0:
               showSubPage(2);
               break;
            default:
               _loc1_ = getSubPage(3);
               _loc1_.visible = false;
         }
      }
      
      public function resetPKList() : void
      {
         var _loc1_:CommonSubUI = null;
         if(m_currentShowPage == 3)
         {
            _loc1_ = getSubPage(3);
            _loc1_.abs_addInit();
         }
      }
   }
}

