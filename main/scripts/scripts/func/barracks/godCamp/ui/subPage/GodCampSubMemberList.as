package func.barracks.godCamp.ui.subPage
{
   import flash.display.DisplayObjectContainer;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.ui.GodCampMemberItemUI;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class GodCampSubMemberList extends CommonSubUI
   {
      
      private var m_memberItemUIVec:Vector.<GodCampMemberItemUI>;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_funcData:GodCampBuildingData;
      
      public function GodCampSubMemberList(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_funcData = GodCampControl.getInstance().godCampFuncData;
         m_memberItemUIVec = new Vector.<GodCampMemberItemUI>();
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         _loc1_ = 1;
         while(_loc1_ <= 10)
         {
            m_memberItemUIVec.push(new GodCampMemberItemUI(m_content["fla_mcFriendItem" + _loc1_],m_parentPanel,_loc1_));
            m_pageControl.pushPageItem(m_memberItemUIVec[_loc1_ - 1]);
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "GodCamp_SubPage_Member";
         m_resourceName = "GodCamp";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_pageControl.dataLength = m_funcData.memberPlayerVec.length;
         m_pageControl.abs_update();
      }
   }
}

