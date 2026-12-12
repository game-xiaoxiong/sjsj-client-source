package func.kingdom.ui.building.wall
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.KingdomSoldierConfigData;
   import func.kingdom.data.KingdomWallConfigData;
   import func.kingdom.data.KingdomWallConfigDataItem;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.protocal.KingdomWallSend;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class WallSetSoldier extends CommonSubUI
   {
      
      private var m_setSoldierVec:Vector.<SoldierItem>;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_curPage:int = 1;
      
      private var m_txtCanFight:TextField;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_wallData:WallBuildingData;
      
      public function WallSetSoldier(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_setSoldierVec = new Vector.<SoldierItem>();
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_setSoldierVec.push(new SoldierItem(m_content["fla_mcBuyItem" + _loc1_],m_parentPanel,_loc1_));
            m_pageControl.pushPageItem(m_setSoldierVec[_loc1_ - 1]);
            m_setSoldierVec[_loc1_ - 1].addEventListener("change",onSoldierChange);
            _loc1_++;
         }
         m_pageControl.addEventListener("change",onPageChange);
         m_txtCanFight = m_content["fla_txtFighted"];
         m_btnConfirm = m_content["fla_btnSaveSoldier"];
         m_btnConfirm.addEventListener("click",onMouseClick);
         m_wallData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
      }
      
      private function onSoldierChange(param1:Event) : void
      {
         var _loc3_:KingdomWallConfigDataItem = KingdomWallConfigData.getInstance().getItem(m_wallData.level);
         var _loc2_:int = m_wallData.getTotalFightNum();
         m_txtCanFight.text = StringUtil.format("{0}/{1}",_loc2_,_loc3_.fightSoldierNum);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         KingdomWallSend.request_unify_expedition_equip_wall_soldier(m_wallData.tempSoldier);
         m_parentPanel.hide();
      }
      
      private function onPageChange(param1:Event) : void
      {
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_pageControl.dataLength = KingdomSoldierConfigData.getInstance().getDicLength();
         m_pageControl.abs_update();
         var _loc1_:int = m_wallData.getTotalFightNum();
         var _loc2_:KingdomWallConfigDataItem = KingdomWallConfigData.getInstance().getItem(m_wallData.level);
         m_txtCanFight.text = StringUtil.format("{0}/{1}",_loc1_,_loc2_.fightSoldierNum);
      }
   }
}

