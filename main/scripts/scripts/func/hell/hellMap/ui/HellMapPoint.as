package func.hell.hellMap.ui
{
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapConfigData;
   import func.hell.hellMap.data.HellMapConfigDataItem;
   import func.hell.hellMap.data.HellMapData;
   import ui.adventure.AdventureMapContorl;
   import ui.adventure.AdventureTipControl;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class HellMapPoint extends CommonSubUI
   {
      
      public static const STATUS_OPEN:int = 1;
      
      public static const STATUS_READY:int = 2;
      
      public static const STATUS_HIDE:int = 3;
      
      public static const STATUS_FUTURE:int = 4;
      
      public static const STATUS_NEED_CAMP:int = 5;
      
      public static const STATUS_NEED_REPUTATION:int = 6;
      
      private var m_mcHolder:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_resetBmp:ResetBitmap;
      
      private var m_btnFilter:Array;
      
      private var m_curConfigDataItem:HellMapConfigDataItem;
      
      private var m_enable:Boolean = false;
      
      private var m_pointStatus:int;
      
      private var m_funcData:HellMapData;
      
      private var m_curGroupData:AdventureGroup;
      
      private var m_firstPassId:int;
      
      public function HellMapPoint(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_funcData = HellMapControl.getInstance().funcData;
         m_mcHolder = m_content["fla_mcPointHiolder"];
         m_txtName = new F_label(m_content["fla_txtPointName"]);
         m_txtName.textField.autoSize = "left";
         m_txtName.bold = true;
         m_resetBmp = new ResetBitmap();
         m_mcHolder.buttonMode = true;
         m_mcHolder.addChild(m_resetBmp);
         m_mcHolder.addEventListener("mouseOut",onHolderOut);
         m_mcHolder.addEventListener("mouseOver",onHolderOver);
         m_content.addEventListener("click",onContentClick);
      }
      
      private function onHolderOut(param1:MouseEvent) : void
      {
         m_mcHolder.filters = [];
         if(!m_curGroupData)
         {
            return;
         }
         AdventureTipControl.getInstance().hideTip();
      }
      
      private function onContentClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         switch(m_pointStatus - 1)
         {
            case 0:
               AdventureModel.getInstance().setGroupId(m_curConfigDataItem.pointGroup);
               AdventureMapContorl.ADVENTURE_MAP_TYPE = 3;
               RoomControl.getInstance().openHallPanel(1);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("请先通关上一个副本");
               break;
            case 2:
               PromptControl.getInstance().debugText("这是错误",1);
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("敬请期待");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("你还未加入阵营");
               break;
            case 5:
               _loc2_ = m_funcData.camp == 1 ? "幽暗城" : "风灵谷";
               PromptControl.getInstance().autoDestroyText("功勋不足，请进入" + _loc2_ + "完成委托");
         }
      }
      
      private function onHolderOver(param1:MouseEvent) : void
      {
         m_mcHolder.filters = m_btnFilter;
         if(!m_curGroupData)
         {
            return;
         }
         HellMapControl.getInstance().curOverPoint = m_curConfigDataItem.pointId;
         AdventureTipControl.getInstance().showTip(m_curGroupData);
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
      }
      
      private function resetTxtPos(param1:Event) : void
      {
         m_txtName.x = m_resetBmp.width / 2 - m_txtName.width / 2;
         m_txtName.y = m_resetBmp.height + 10;
      }
      
      private function updateByAdventureData(param1:AdventureGroup) : void
      {
         var _loc3_:int = 0;
         var _loc2_:uint = 0;
         m_curGroupData = param1;
         _loc3_ = 0;
         while(_loc3_ < m_curGroupData.getList().length)
         {
            if(m_curGroupData.getList()[_loc3_].passId % 10 == 1)
            {
               m_firstPassId = m_curGroupData.getList()[_loc3_].passId;
               break;
            }
            _loc3_++;
         }
         m_pointStatus = HellMapControl.getInstance().checkPointStatus(m_uiIndex);
         switch(m_pointStatus - 1)
         {
            case 0:
               m_enable = true;
               visible = true;
               m_content.filters = [];
               _loc2_ = m_funcData.camp == 1 ? 255 : 16711680;
               m_txtName.textField.filters = [new GlowFilter(_loc2_,1,6,6,2,3)];
               m_btnFilter = [new GlowFilter(_loc2_,1,10,10,1,3)];
               HellMapControl.getInstance().updateRoute(m_uiIndex);
               break;
            case 1:
            case 5:
               visible = true;
               m_enable = false;
               m_txtName.textField.filters = [];
               m_content.filters = ColorTool.FILTER_GREY_COLOR;
               m_btnFilter = [];
               HellMapControl.getInstance().updateRoute(m_uiIndex);
               break;
            case 2:
            case 4:
               visible = false;
               m_enable = false;
               m_txtName.textField.filters = [];
               m_content.filters = ColorTool.FILTER_GREY_COLOR;
               m_btnFilter = [];
               break;
            case 3:
               visible = true;
               m_enable = false;
               m_txtName.textField.filters = [];
               m_content.filters = ColorTool.FILTER_GREY_COLOR;
               m_btnFilter = [];
         }
      }
      
      public function update() : void
      {
         var _loc4_:int = m_uiIndex;
         var _loc3_:int = m_funcData.camp;
         if(_loc3_ == 0)
         {
            _loc3_ = 1;
         }
         var _loc5_:HellMapConfigDataItem = HellMapConfigData.getInstance().getItem(_loc4_);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc1_:Array = AdventureModel.getInstance().adventureList;
         var _loc2_:AdventureGroup = _loc1_[_loc5_.pointGroup];
         if(!_loc2_)
         {
            visible = false;
            m_mcHolder.mouseChildren = false;
            m_enable = false;
            return;
         }
         x = _loc5_.pointX;
         y = _loc5_.pointY;
         m_txtName.text = _loc5_.pointName;
         m_resetBmp.addEventListener("IconComplete",resetTxtPos);
         m_resetBmp.getBitmapDataByStr(_loc5_.pointBmp);
         m_curConfigDataItem = _loc5_;
         updateByAdventureData(_loc2_);
      }
   }
}

