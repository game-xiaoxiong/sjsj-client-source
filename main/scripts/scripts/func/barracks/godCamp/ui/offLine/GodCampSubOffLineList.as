package func.barracks.godCamp.ui.offLine
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import utils.CommonUtils;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class GodCampSubOffLineList extends CommonSubUI
   {
      
      private var m_memberItemUIVec:Vector.<GodCampSubOffLineItem>;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_funcData:GodCampBuildingData;
      
      private var m_endTime:TextField;
      
      public function GodCampSubOffLineList(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_funcData = GodCampControl.getInstance().godCampFuncData;
         m_memberItemUIVec = new Vector.<GodCampSubOffLineItem>();
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_memberItemUIVec.push(new GodCampSubOffLineItem(m_content["fla_mcOffLine" + _loc1_],m_parentPanel,_loc1_));
            m_pageControl.pushPageItem(m_memberItemUIVec[_loc1_ - 1]);
            _loc1_++;
         }
         m_endTime = m_content["fla_txtEndTime"];
         m_endTime.text = "";
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "GodCamp_OffLine_Mc";
         m_resourceName = "GodCamp";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc3_:Array = GodCampControl.getInstance().m_ImpeachList;
         m_pageControl.dataLength = _loc3_ ? _loc3_.length : 0;
         m_pageControl.abs_update();
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = GodCampControl.getInstance().m_impeachEndTime - _loc4_;
         var _loc2_:int = _loc1_ < 86400 ? 2 : 2;
         m_endTime.text = "弹劾结束时间:" + CommonUtils.getChangeTimeFormat(_loc1_,2,_loc2_) + "后";
      }
   }
}

